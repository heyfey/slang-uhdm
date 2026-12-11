module top(output logic [31:0] o);
  function automatic logic signed [7:0] fw(logic signed [7:0] f);
    return f + 15;
  endfunction
  localparam logic signed [7:0] P = fw(1);
  assign o = P;
endmodule
