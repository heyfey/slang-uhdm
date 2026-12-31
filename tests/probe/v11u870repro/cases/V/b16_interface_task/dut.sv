interface ifc;
  int q, w;
  task t();
    begin
      randsequence(go) go : { q = 4; }; endsequence
      w = 1;
    end
  endtask
endinterface
module top;
  ifc i();
  initial i.t();
endmodule
