package pkg;
  parameter logic [1:0] P = 'h2;
endpackage
module top (output logic a);
  localparam logic [1:0] L = 'h2;
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::P);
endmodule
