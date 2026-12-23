module top(output logic [31:0] o);
  function automatic logic fw(logic f);
    return ~f;
  endfunction
  localparam logic P = fw(1'b0);
  assign o = P;
endmodule
