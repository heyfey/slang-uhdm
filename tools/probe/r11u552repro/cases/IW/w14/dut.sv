package p;
  localparam int PW = 16;
endpackage
interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module unref (bus_if.register register_if, output logic [15:0] o);
  assign o = register_if.write_data[0+:p::PW];
endmodule

module top;
endmodule
