module top(output logic [31:0] o);
  function automatic logic [7:0] fw(logic [7:0] f);
    return 8'hx5;
  endfunction
  localparam logic [7:0] P = fw(1);
  assign o = P;
endmodule
