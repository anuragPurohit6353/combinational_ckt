module tb_half_subtractor;
    reg a, b;                 // Inputs
    wire diff, borrow;        // Outputs

    // Instantiate the half subtractor
    half_subtractor uut (
        .a(a),
        .b(b),
        .diff(diff),
        .borrow(borrow)
    );

    integer i; // loop variable

    initial begin
        $display("Time\tA\tB\tDiff\tBorrow");
        $display("-----------------------------");

        // Try all combinations of a and b (00, 01, 10, 11)
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i;  // Assign both bits at once
            #10;         // Wait 10ns for output to settle
            $display("%0dns\t%b\t%b\t%b\t%b", $time, a, b, diff, borrow);
        end

        $finish; // End simulation
    end
endmodule