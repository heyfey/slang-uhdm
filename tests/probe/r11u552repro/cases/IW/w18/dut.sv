interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module unref (bus_if.register register_if, output logic [7:0] o);
  localparam int W = 8;
  always_comb begin
    if (register_if.write_data[0+:W] == 8'h0) o = '0;
    else o = register_if.write_data[W+:W];
  end
endmodule

module top;
  bus_if b();
  logic [7:0] o;
  unref u(.register_if(b), .o(o));
endmodule
