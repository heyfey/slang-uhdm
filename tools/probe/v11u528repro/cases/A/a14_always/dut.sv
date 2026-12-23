package cfg_pkg;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top(output logic [7:0] q, r);
  always_comb q = cfg_pkg::LUT[1];
  function automatic logic [7:0] pick(input int i);
    return cfg_pkg::LUT[2];
  endfunction
  assign r = pick(0);
endmodule
