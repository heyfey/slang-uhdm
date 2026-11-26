module top #(parameter logic [1:0] P = 2'b10) (output a);
  function automatic logic get_first(logic [1:0] x); return x[1]; endfunction
  assign a = get_first(P);
endmodule
