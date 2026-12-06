`timescale 1ns / 1ns

module mux41testbench;

reg a,b,c,d;
reg s1,s0;
wire y;

integer i,j;

mux41 uut (
    .a(a),.b(b),.c(c),.d(d),.s1(s1),.s0(s0),.y(y)
);

initial begin
    $dumpfile("mux41.vcd");
    $dumpvars(1, mux41testbench);
    $display("a b c d | s1 s0 | y");
    $display("-------------------");

    for(i=0;i<16;i=i+1) begin
        {a,b,c,d}=i;
        for(j=0;j<4;j=j+1) begin
            {s1,s0}=j;
            #10;
            $display("%b %b %b %b | %b %b | %b", a,b,c,d,s1,s0,y);
        end
    end

    $finish;
end

endmodule