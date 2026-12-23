module dut (output logic [31:0] o);
  function automatic logic [31:0] f();
    logic [31:0] r;
    r = 0;
    r[2] = 1'b1;
    return r;
  endfunction
  localparam logic [31:0] P = f();
  assign o = P;
endmodule
