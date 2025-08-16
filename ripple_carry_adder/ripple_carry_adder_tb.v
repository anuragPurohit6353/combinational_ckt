module ripple_carry_adder_tb;
reg [3:0]a;
reg [3:0]b;
reg cin;
wire [3:0]sum;
wire carry;

ripple_carry_adder dut(.a(a),.b(b),.cin(cin),.sum(sum),.carry(carry));
  integer i, j, k;

initial begin
    $display(" a    b   cin | sum  carry");
    $display("---------------------------");

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin
                a   = i;
                b   = j;
                cin = k;
                #1; // small delay for simulation update
                $display("%2d  %2d   %b   | %2d    %b", a, b, cin, sum, carry);
            end
        end
    end

    $finish;
end

endmodule