module dut (output logic [3:0] o);
  localparam S = 2;
  function automatic logic [3:0] f();
    typedef enum logic [3:0] { C = S, D } e_t;
    return C;
  endfunction
  assign o = f();
endmodule
