module dut (output logic [63:0] o);
  function automatic logic [63:0] f();
    logic [63:0] r;
    r = 5;
    return r;
  endfunction
  localparam logic [63:0] P = f();
  assign o = P;
endmodule
