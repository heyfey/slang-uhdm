interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module unref #(parameter int W = 8)(bus_if.register register_if, output logic [7:0] o);
  always_comb o = register_if.write_data[W+:W];
endmodule

module top;
  bus_if b();
  logic [7:0] o;
  unref u(.register_if(b), .o(o));
endmodule
