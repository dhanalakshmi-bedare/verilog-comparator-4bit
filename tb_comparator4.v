`timescale 1ns / 1ps

module tb_comparator4;
    reg  [3:0] a, b;
    wire       eq, gt, lt;
    integer    errors, i, j;

    comparator4 uut (.a(a), .b(b), .eq(eq), .gt(gt), .lt(lt));

    initial begin
        errors = 0;
        $display("=== Project 5: 4-bit Comparator ===");
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i;
                b = j;
                #1;
                if (eq !== (a == b) || gt !== (a > b) || lt !== (a < b)) begin
                    $display("FAIL a=%0d b=%0d", a, b);
                    errors = errors + 1;
                end
            end
        end
        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
