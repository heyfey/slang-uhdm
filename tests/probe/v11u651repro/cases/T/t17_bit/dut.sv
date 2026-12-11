module top(output logic [31:0] o);
  function automatic bit fw(bit f);
    return ~f;
  endfunction
  localparam bit P = fw(1'b0);
  assign o = P;
endmodule
