using UnityEngine;

public class AnimationTag : Tag
{
    public AnimationTag(string factor, string chain)
    {
        base.action = factor;
        base.where = chain;
    }
    public override void TakeAction()
    {
        ChainType chain = base.where == ChainType.All.ToString() ? ChainType.All :
        base.where == ChainType.Angle.ToString() ? ChainType.Angle :
        base.where == ChainType.Arm.ToString() ? ChainType.Arm :
        base.where == ChainType.Neck.ToString() ? ChainType.Neck : ChainType.None;
        Graphics3DManager.Instance.BreakChains(base.action, chain);
    }
}