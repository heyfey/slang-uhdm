module mG1 (output logic [7:0] o);
  localparam P = 'h5;
  class C;
    logic [P:0] m;
    function void f(); endfunction
  endclass
  assign o = 8'd0;
endmodule
