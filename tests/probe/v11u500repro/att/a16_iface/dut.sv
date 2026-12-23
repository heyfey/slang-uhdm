// v11u500 attack: interface with a type parameter, instantiated with and without override.
interface bus_if #(parameter type data_t = logic [7:0]);
  localparam int DW = $bits(data_t);
  data_t data;
  logic valid;
endinterface
module dut(output logic o);
  bus_if b0 ();
  bus_if #(.data_t(logic [31:0])) b1 ();
  assign o = b0.valid | b1.valid;
endmodule
