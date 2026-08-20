import cds from '@sap/cds'
// import { data } from '@sap/cds/lib/dbs/cds-deploy';
// import { SELECT, UPDATE } from '@sap/cds/lib/ql/cds-ql';

export default cds.service.impl(async function () {
    const { Books } = this.entities;
    this.before('CREATE', 'Books', req => {
        if (req.data.Price <= 0) {
            req.error(404, 'Price should be greater than zero.');

        }
    });

    this.before('CREATE', 'LoanItems', async(req) => {
        const book = await SELECT.one.from(Books).where({ ID: req.data.Book_ID })
        if (!book) {
            req.error(404, 'No Book Found.');
        }

        if (book.AvailableCopies < req.data.Quantity) {
            req.error(404, 'Available Copies are not sufficent.');
        }
    });

    this.after('READ', 'Books', async(req) => {
        req.forEach(book => {
            book.status = book.AvailableCopies > 0 ? "Available" : "Out of Stock";
        })
    });

    this.on('BorrowBook', async(req) => {
        const { bookid, quantity } = req.data;
        const book = await SELECT.one.from(Books).where({ ID: bookid })
        if (!book) {
            req.error(404, 'No Book Found.');
        }
        if (book.AvailableCopies < quantity) {
            return "Book Out of Stock";
        }
        await UPDATE(Books).set({ AvailableCopies: book.AvailableCopies - quantity }).where({ ID: bookid });
        return "Borrow Successful";
    });

    this.on('ReturnBook', async(req) => {
        const { bookid, quantity } = req.data;
        const book = await SELECT.one.from(Books).where({ ID: bookid })
        if (!book) {
            req.error(404, 'No Book Found.');
        }
        await UPDATE(Books).set({ AvailableCopies: book.AvailableCopies + quantity }).where({ ID: bookid });
        return "Return Successful";
    });

    this.on('AvailableBooks', async () => {
        return SELECT.from(Books).where('AvailableCopies > 0');
    });

})