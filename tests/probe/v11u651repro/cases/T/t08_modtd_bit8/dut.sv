module top(output logic [31:0] o);
  typedef bit [7:0] b_t;
  function automatic bit [7:0] fw(bit [7:0] f);
    return f + 15;
  endfunction
  localparam b_t P = fw(1);
  assign o = P;
endmodule
