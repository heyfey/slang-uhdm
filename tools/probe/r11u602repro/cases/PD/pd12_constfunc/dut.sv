module top();
  function integer f(input integer idx);
    reg [31:0] la[1:-1];
    begin
      la[idx] = 7;
      f = la[idx];
    end
  endfunction
  localparam a = f(0);
endmodule
