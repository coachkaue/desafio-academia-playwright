import { When } from '../support/bdd.js';
import { BancoQaPage } from '../pages/BancoQaPage.js';

When('abro a página do banco QA', async ({ page }) => {
    const bancoQaPage = new BancoQaPage(page);
    await bancoQaPage.abrir();
});

When('deposito {int}', async ({ page }, valor) => {
    const bancoQaPage = new BancoQaPage(page);
    await bancoQaPage.depositar(valor);
});