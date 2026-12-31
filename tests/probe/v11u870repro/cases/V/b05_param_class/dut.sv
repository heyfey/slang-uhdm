class K #(parameter int P = 1);
  int q, w;
  task t();
    begin
      randsequence(go) go : { q = 4; }; endsequence
      w = P;
    end
  endtask
endclass
module top;
  K #(3) k;
  K kd;
  initial begin k = new; k.t(); kd = new; kd.t(); end
endmodule
