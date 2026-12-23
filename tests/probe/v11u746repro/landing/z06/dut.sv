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
module host (bus_if.host b);
  assign b.address = '0;
  assign b.data = '0;
endmodule
module top (output logic [2:0] o);
  bus_if #(.AW(8)) b0 ();
  bus_if #(.AW(12), .DW(16)) b1 ();
  bus_if b2 ();
  host h0 (.b(b0));
  host h1 (.b(b1));
  host h2 (.b(b2));
  dev d0 (.b(b0), .o(o[0]));
  dev d1 (.b(b1), .o(o[1]));
  if (1) begin : g
    dev d2 (.b(b2), .o(o[2]));
  end
endmodule
