package pkg;
  localparam logic [1:0] P = 2'b01;
endpackage
module top (output logic a);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::P);
endmodule
