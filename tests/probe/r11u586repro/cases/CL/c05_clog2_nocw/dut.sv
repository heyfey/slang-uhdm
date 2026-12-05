module child #(parameter AW = 32)
  (input logic [AW-1:0] a, output logic [AW-1:0] o);
  assign o = a;
endmodule
module dut (input logic [12:0] a, output logic [12:0] o);
  child #(.AW($clog2(8192))) u (.a(a), .o(o));
endmodule
