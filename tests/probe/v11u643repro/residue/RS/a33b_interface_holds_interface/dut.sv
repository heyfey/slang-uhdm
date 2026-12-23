interface sub_if #(parameter int Q = 1) ();
  logic s;
endinterface
interface bus #(parameter int unsigned W = 9) ();
  logic [W:0] data;
  sub_if si ();
endinterface
module dut (output logic [9:0] q);
  bus b ();
  assign q = b.data;
endmodule
