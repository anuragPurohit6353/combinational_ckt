module half_adder(input a , input b , output sum , output carry);
    assign sum = a ^ b;
    assign carry = a & b ;
endmodule

module full_adder(input a , input b , input cin , output sum , output carry);
wire w1,w2,w3;
half_adder HA1(.a(a),.b(b),.sum(w1),.carry(w2));
half_adder HA2(.a(w1),.b(cin),.sum(sum),.carry(w3));
or or1(carry,w2,w3);
endmodule

module ripple_carry_adder(input [3:0]a , input [3:0]b , input cin , output [3:0]sum , output carry);
wire w1,w2,w3;
wire c1,c2,c3;
full_adder FA1(.a(a[0]),.b(b[0]),.cin(cin),.sum(sum[0]),.carry(c1));
full_adder FA2(.a(a[1]),.b(b[1]),.cin(c1),.sum(sum[1]),.carry(c2));
full_adder FA3(.a(a[2]),.b(b[2]),.cin(c2),.sum(sum[2]),.carry(c3));
full_adder FA4(.a(a[3]),.b(b[3]),.cin(c3),.sum(sum[3]),.carry(carry));
endmodule