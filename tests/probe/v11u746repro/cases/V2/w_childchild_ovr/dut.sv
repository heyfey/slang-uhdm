interface bus_if #(parameter int AW = 8, parameter int DW = 32);
  logic [AW-1:0] address;
  logic [DW-1:0] data;
  modport host (output address, output data);
  modport dev (input address, input data);
endinterface
module leaf (input logic [3:0] i_address, output logic o);
  assign o = ^i_address;
endmodule
module dev (bus_if.dev b, output logic o);
  leaf u (.i_address(b.address[3:0]), .o(o));
endmodule
module mid (bus_if.dev b, output logic o);
  if (1) begin : gm
    dev dd (.b(b), .o(o));
  end
endmodule
module top (output logic [1:0] o);
  bus_if #(.AW(8)) b0 ();
  bus_if #(.AW(12), .DW(16)) b1 ();
  bus_if b2 ();
  dev d0 (.b(b0), .o(o[0]));
  mid m2 (.b(b1), .o(o[1]));
endmodule
