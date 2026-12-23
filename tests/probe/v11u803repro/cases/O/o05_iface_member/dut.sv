`define TG(Q, I) Q``.value[I]
interface ifc;
  logic [3:0] value;
endinterface
module top(output logic y);
  ifc i0();
  assign i0.value = 4'h5;
  assign y = `TG(i0, 1);
endmodule
