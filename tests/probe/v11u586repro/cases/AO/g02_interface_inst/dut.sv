interface bus_if #(parameter WD = 32) ();
  logic [7:0] d;
endinterface
module dut (output logic [7:0] q);
  bus_if #(.WD($clog2(8192))) u_if ();
  assign q = u_if.d;
endmodule
