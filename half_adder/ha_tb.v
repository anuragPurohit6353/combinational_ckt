module ha_tb();
reg a,b;
wire sum,carry;

half_adder dut(.a(a),.b(b),.sum(sum),.carry(carry));
integer i;
initial begin
   $display("A B | SUM Carry");
   $display("------x-------");

    for(i = 0;i<4;i=i+1) begin
        {a , b} = i;
        #10 
        $display("%b %b | %b %b",a,b,sum,carry);
    end

end

endmodule