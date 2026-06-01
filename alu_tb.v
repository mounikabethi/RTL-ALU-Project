`timescale 1ns/1ps

module alu_tb;

reg [7:0] A, B;
reg [2:0] Sel;
wire [7:0] Result;

alu uut (
    .A(A),
    .B(B),
    .Sel(Sel),
    .Result(Result)
);

initial begin

A = 8'd10; B = 8'd5; Sel = 3'b000; #10;
A = 8'd10; B = 8'd5; Sel = 3'b001; #10;
A = 8'd10; B = 8'd5; Sel = 3'b010; #10;
A = 8'd10; B = 8'd5; Sel = 3'b011; #10;
A = 8'd10; B = 8'd5; Sel = 3'b100; #10;
A = 8'd10; B = 8'd5; Sel = 3'b101; #10;
A = 8'd10; B = 8'd5; Sel = 3'b110; #10;
A = 8'd10; B = 8'd5; Sel = 3'b111; #10;

$finish;

end

endmodule
