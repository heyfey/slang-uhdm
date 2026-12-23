module child #(parameter AW = 32, parameter CW = AW)
  (input logic [AW-1:0] a, output logic [CW-1:0] o);
  assign o = a;
endmodule
module dut (input logic [12:0] a, output logic [12:0] o);
  child #(.AW($clog2(8192) + 0)) u (.a(a), .o(o));
endmodule
