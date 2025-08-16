module full_adder_tb();
reg a , b , cin;
wire sum,carry;

full_adder dut(.a(a),.b(b),.cin(cin),.sum(sum),.carry(carry));

integer i;
initial begin
    $display(" A B Cin | Sum Cout ");
    $display("---------+----------");

    // Loop through all 8 possible combinations
    for (i = 0; i < 8; i = i + 1) begin
        {a, b, cin} = i;   // Assign i's bits to A, B, Cin
        #10;               // Wait for propagation
        $display(" %b %b  %b  |  %b    %b", a, b, cin, sum, carry);
    end

    $finish;
end


endmodule