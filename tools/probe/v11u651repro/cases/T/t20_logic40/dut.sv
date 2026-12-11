module top(output logic [31:0] o);
  function automatic logic [39:0] fw(logic [39:0] f);
    return f << 20;
  endfunction
  localparam logic [39:0] P = fw(1);
  assign o = P;
endmodule
