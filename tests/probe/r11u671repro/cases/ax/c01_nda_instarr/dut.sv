module sub (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] w = a ^ 8'h1;
    assign o = w;
  end
endmodule
module dut (input logic [7:0] a, output logic [7:0] o [2]);
  sub u [1:0] (.a(a), .o(o));
endmodule
