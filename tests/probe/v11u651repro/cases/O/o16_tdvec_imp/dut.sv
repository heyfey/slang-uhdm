package pk;
  typedef logic [7:0] b_t;
  function automatic logic [7:0] fv(logic [7:0] f);
    return f + 8'd3;
  endfunction
endpackage
module top import pk::*; (output logic [7:0] o);
  localparam b_t P = fv(8'd1);
  assign o = P;
endmodule
