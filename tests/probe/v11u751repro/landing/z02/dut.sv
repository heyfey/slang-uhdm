package pk;
  class blk;
    int id;
    string name;
    blk subs[$];
  endclass
  class reg_map;
    blk blks[$];
    int ids[$];
    function void find(input blk blks[$], string name);
      foreach (this.blks[k]) begin
        if (this.blks[k].name == name) return;
      end
      foreach (blks[j]) begin
        if (blks[j].id == 0) return;
      end
    endfunction
    function void count(input int ids[$]);
      foreach (this.ids[k]) begin
        if (this.ids[k] == 3) return;
      end
    endfunction
    function void walk(blk b);
      foreach (b.subs[i]) begin
        if (b.subs[i].id == 1) return;
      end
      foreach (this.blks[n]) begin
        if (this.blks[n].id == 2) return;
      end
    endfunction
  endclass
endpackage
module top ();
  import pk::*;
  reg_map m;
endmodule
