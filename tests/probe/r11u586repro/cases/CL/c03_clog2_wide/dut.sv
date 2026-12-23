module child #(parameter AW = 32, parameter CW = AW)
  (input logic [AW-1:0] a, output logic [CW-1:0] o);
  assign o = a;
endmodule
module dut (input logic [12:0] a, output logic [12:0] o);
  child #(.AW($clog2(({32'h2000_5000, 32'h2000_4000} ^ {32'h2000_5FFF, 32'h2000_4FFF}) & {32{1'b1}}))) u (.a(a), .o(o));
endmodule
