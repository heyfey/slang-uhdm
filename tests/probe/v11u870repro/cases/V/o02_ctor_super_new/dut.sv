class B;
  int w;
  function new(); w = 1; endfunction
endclass
class K extends B;
  int q;
  function new();
    super.new();
    begin
      randsequence(go) go : { q = 4; }; endsequence
      w = 2;
    end
  endfunction
endclass
module top;
  K k;
  initial k = new;
endmodule
