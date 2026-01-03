package test;

import base.BaseTest;
import org.testng.annotations.Test;
import pages.ButtonsPage;

public class ButtonsTest extends BaseTest {

    @Test
    public void testDynamicButtonClick() {
        ButtonsPage page = new ButtonsPage(driver);
        page.open();
        page.clickDynamicButton();
    }
}








