interface bus_if #(parameter int W = 8);
  logic [W-1:0] d;
endinterface
module m (bus_if b, output logic [31:0] n);
  logic [b.W-1:0] v;
  assign v = b.d;
  assign n = $bits(v);
endmodule
module dut (output logic [31:0] n);
  bus_if #(.W(6)) bi ();
  m u (.b(bi), .n(n));
endmodule
