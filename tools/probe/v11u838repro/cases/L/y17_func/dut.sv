module top(output logic [31:0] o);
  function automatic logic [31:0] f();
    localparam [7:0] p = 5;
    return p;
  endfunction
  assign o = f();
endmodule
