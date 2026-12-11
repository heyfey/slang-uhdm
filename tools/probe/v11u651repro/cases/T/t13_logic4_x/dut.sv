module top(output logic [31:0] o);
  function automatic logic [3:0] fw(logic [3:0] f);
    return 4'b1x0z;
  endfunction
  localparam logic [3:0] P = fw(1);
  assign o = P;
endmodule
