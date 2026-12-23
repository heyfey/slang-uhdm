// r11u500 TB: a type parameter whose DEFAULT is another type parameter, top module.
module dut #(parameter type id_t = logic [1:0], parameter type rid_t = id_t) (output logic o);
  localparam int D = (1 << $bits(rid_t));
  localparam int E = $bits(id_t);
  assign o = '0;
endmodule
