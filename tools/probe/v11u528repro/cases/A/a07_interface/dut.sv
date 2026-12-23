package cfg_pkg;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
interface bus_if;
  logic [7:0] data;
  assign data = cfg_pkg::LUT[2];
endinterface
module top(output logic [7:0] q);
  bus_if u_bus();
  assign q = u_bus.data;
endmodule
