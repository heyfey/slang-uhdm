interface ui;
  logic a;
  function automatic logic get();
    return a;
  endfunction
endinterface
module top;
  logic b;
endmodule
