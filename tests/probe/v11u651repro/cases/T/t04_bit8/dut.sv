module top(output logic [31:0] o);
  function automatic bit [7:0] fw(bit [7:0] f);
    return f + 15;
  endfunction
  localparam bit [7:0] P = fw(1);
  assign o = P;
endmodule
