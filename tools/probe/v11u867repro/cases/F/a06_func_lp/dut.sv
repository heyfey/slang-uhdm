module top(output [15:0] o);
  function automatic [15:0] f();
    localparam [15:0] L = "ab";
    return L;
  endfunction
  assign o = f();
endmodule
