module top #(parameter int unsigned P = fw(1)) (output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  assign o = P;
endmodule
