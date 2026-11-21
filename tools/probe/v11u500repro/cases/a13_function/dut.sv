// v11u500 attack: $bits(T) in a function body, function called in a localparam.
module leaf #(parameter type d_t = logic [4:0]) (output logic o);
  function automatic int width();
    return $bits(d_t);
  endfunction
  localparam int D = width();
  localparam int E = $bits(d_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [9:0])) u2 (.o(o2));
endmodule
