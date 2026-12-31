class C;
  int x, y;
  function new();
    y = 0;
    begin
      randsequence(main) main : { x = 1; }; endsequence
      y = 2;
    end
  endfunction
endclass
module top;
  C c;
  initial c = new;
endmodule
