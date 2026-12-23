module top(output logic [15:0] o);
  function automatic logic [15:0] f();
    localparam P = 8'd3 << 4;
    return P;
  endfunction
  assign o = f();
endmodule
