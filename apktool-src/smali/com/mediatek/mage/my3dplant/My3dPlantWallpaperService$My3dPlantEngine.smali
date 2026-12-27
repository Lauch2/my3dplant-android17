.class public Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
.super Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;
.source "My3dPlantWallpaperService.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "My3dPlantEngine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;
    }
.end annotation


# static fields
.field protected static final BATTERY_CHECK_PERIOD_MS:J = 0x493e0L

.field private static final BATTERY_LEVEL1:F = 0.5f

.field private static final BATTERY_LEVEL2:F = 0.3f

.field private static final BATTERY_LEVEL3:F = 0.1f

.field private static final BRANCH_TYPE:I = 0x1

.field private static final FLOOR_PLANE_DISTANCE:F = -0.34f

.field private static final GRAVITY:F = 2.0E-4f

.field private static final LEAF_TYPE:I = 0x0

.field public static final TAG:Ljava/lang/String; = "My3dPlant-WService"

.field private static final TRUNK_TYPE:I = 0x2

.field private static final UPDATE_PERIOD_MS:J = 0xaL


# instance fields
.field private final CAMERA_POSITION:Lcom/mediatek/ngin3d/Vec3;

.field private final CAMERA_TARGET:Lcom/mediatek/ngin3d/Vec3;

.field private final FLOOR_PLANE_NORMAL:Lcom/mediatek/ngin3d/Vec3;

.field private final LANDSCAPE_FOV:F

.field private final PORTRAIT_FOV:F

.field private mAccelerometer:Landroid/hardware/Sensor;

.field private mAnimTime:F

.field private mAudioManager:Landroid/media/AudioManager;

.field private mAudioPermission:Z

.field private mBatInfoReceiver:Landroid/content/BroadcastReceiver;

.field private mBlowTime:F

.field private mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

.field private mCharging:Z

.field private mCurrBgColor:Ljava/lang/String;

.field mDanceAnim:Landroid/animation/ValueAnimator;

.field private mDefaultColor:Ljava/lang/String;

.field mDisplay:Landroid/view/Display;

.field private mElapsedLast:J

.field private mEnableLight:Z

.field private mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

.field mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

.field private final mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

.field private mFireflyTime:F

.field private mGestureDetector:Landroid/view/GestureDetector;

.field final mGesturelistener:Landroid/view/GestureDetector$SimpleOnGestureListener;

.field private mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

.field mGravityOffset:Lcom/mediatek/ngin3d/Vec3;

.field private mGrowNodes:[Lcom/mediatek/ngin3d/ActorNode;

.field private mIsChargingAnim:Z
.field private mTouchOk:Z
.field private mLastBatteryCheck:J

.field private mLastTouch:Lcom/mediatek/ngin3d/Point;

.field private mLight:Lcom/mediatek/ngin3d/Light;

.field private mLightAxis:Lcom/mediatek/ngin3d/Vec3;

.field private mLightColour:Lcom/mediatek/ngin3d/Color;

.field private mLightDay:Lcom/mediatek/ngin3d/Color;

.field private mLightDusk:Lcom/mediatek/ngin3d/Color;

.field private mLightOrigin:Lcom/mediatek/ngin3d/Vec3;

.field private mLightRotation:Lcom/mediatek/ngin3d/Rotation;

.field private mMicRecorder:Landroid/media/MediaRecorder;

.field private mMicUnsupported:Z

.field private mMicroDetection:Z

.field private mReduceMotion:Z
.field private mNightRest:Z
.field private mNightActive:Z
.field private mLockRotation:Z
.field private mBloomDblTap:Z
.field private mTouchGate:Z
.field private mTouchArea:F
.field private mShowTouchArea:Z
.field private mResizeCorner:Z
.field private mBoxActor:Lcom/mediatek/ngin3d/Image;
.field private mScreenW:I
.field private mScreenH:I
.field private mBoxCx:F
.field private mBoxCy:F
.field private mBoxHalfW:F
.field private mBoxHalfH:F
.field private mMotionSensitivity:F

.field private mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

.field private mOriginalRootRotation:Lcom/mediatek/ngin3d/Quaternion;

.field private mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

.field private mPlant:Lcom/mediatek/ngin3d/Glo3D;

.field private final mPlantLayer:Lcom/mediatek/ngin3d/Layer;

.field private mPrefBgColor:Ljava/lang/String;

.field private mPrefs:Landroid/content/SharedPreferences;

.field private mPullRotation:Lcom/mediatek/ngin3d/Quaternion;

.field mRotAnim:Landroid/animation/ValueAnimator;

.field mScaleAnim:Landroid/animation/ValueAnimator;

.field private mSceneGravity:Lcom/mediatek/ngin3d/Vec3;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private final mStage:Lcom/mediatek/ngin3d/Stage;

.field private mTimeDown:F

.field private mTimeOfDay:Landroid/text/format/Time;

.field private mTimeOffset:F

.field private mTouchPoint:Lcom/mediatek/ngin3d/Point;

.field private final mUpdateHandler:Landroid/os/Handler;

.field private final mUpdateTask:Ljava/lang/Runnable;

.field private mXRot:F

.field private mYRot:F

.field final synthetic this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;


# direct methods
.method public constructor <init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;)V
    .locals 9
    .param p1, "this$0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/16 v4, 0xff

    .line 199
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    .line 200
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;)V

    .line 112
    new-instance v0, Lcom/mediatek/ngin3d/Layer;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Layer;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    .line 113
    new-instance v0, Lcom/mediatek/ngin3d/Layer;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Layer;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    .line 119
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Point;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchPoint:Lcom/mediatek/ngin3d/Point;

    .line 120
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Point;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLastTouch:Lcom/mediatek/ngin3d/Point;

    .line 122
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGravityOffset:Lcom/mediatek/ngin3d/Vec3;

    .line 134
    new-instance v0, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mOriginalRootRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 136
    new-instance v0, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPullRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 138
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    .line 139
    new-instance v0, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    invoke-direct {v0}, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    .line 149
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    const v1, -0x46ae48e9    # -2.0E-4f

    invoke-direct {v0, v5, v1, v5}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSceneGravity:Lcom/mediatek/ngin3d/Vec3;

    .line 151
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v0, v5, v7, v5}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->FLOOR_PLANE_NORMAL:Lcom/mediatek/ngin3d/Vec3;

    .line 158
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    const v1, 0x419aef9e    # 19.367f

    const v2, 0x4245a8f6    # 49.415f

    const v3, 0x41dc8937    # 27.567f

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->CAMERA_POSITION:Lcom/mediatek/ngin3d/Vec3;

    .line 159
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    const v1, -0x3ec24189    # -11.859f

    const v2, -0x3f73f7cf    # -4.376f

    const v3, -0x3e7eb646    # -16.161f

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->CAMERA_TARGET:Lcom/mediatek/ngin3d/Vec3;

    .line 160
    const v0, 0x41bf3333    # 23.9f

    iput v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->PORTRAIT_FOV:F

    .line 161
    const/high16 v0, 0x42000000    # 32.0f

    iput v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->LANDSCAPE_FOV:F

    .line 168
    new-array v0, v8, [Lcom/mediatek/ngin3d/ActorNode;

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGrowNodes:[Lcom/mediatek/ngin3d/ActorNode;

    .line 176
    new-instance v0, Landroid/text/format/Time;

    invoke-direct {v0}, Landroid/text/format/Time;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    .line 184
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    .line 189
    iput-boolean v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEnableLight:Z

    .line 190
    iput-boolean v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mIsChargingAnim:Z

    .line 191
    iput-boolean v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicroDetection:Z

    .line 206
    new-instance v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$1;

    invoke-direct {v0, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$1;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBatInfoReceiver:Landroid/content/BroadcastReceiver;

    .line 215
    new-instance v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;

    invoke-direct {v0, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGesturelistener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    .line 661
    new-instance v0, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightRotation:Lcom/mediatek/ngin3d/Rotation;

    .line 662
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v0, v5, v5, v7}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightAxis:Lcom/mediatek/ngin3d/Vec3;

    .line 663
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    const/high16 v1, -0x3d380000    # -100.0f

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {v0, v5, v1, v2}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightOrigin:Lcom/mediatek/ngin3d/Vec3;

    .line 664
    new-instance v0, Lcom/mediatek/ngin3d/Color;

    invoke-direct {v0, v4, v4, v4, v4}, Lcom/mediatek/ngin3d/Color;-><init>(IIII)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightColour:Lcom/mediatek/ngin3d/Color;

    .line 665
    new-instance v0, Lcom/mediatek/ngin3d/Color;

    invoke-direct {v0, v4, v4, v4, v4}, Lcom/mediatek/ngin3d/Color;-><init>(IIII)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightDay:Lcom/mediatek/ngin3d/Color;

    .line 666
    new-instance v0, Lcom/mediatek/ngin3d/Color;

    const/16 v1, 0x80

    invoke-direct {v0, v4, v1, v8, v4}, Lcom/mediatek/ngin3d/Color;-><init>(IIII)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightDusk:Lcom/mediatek/ngin3d/Color;

    .line 734
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateHandler:Landroid/os/Handler;

    .line 735
    new-instance v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;

    invoke-direct {v0, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateTask:Ljava/lang/Runnable;

    .line 201
    iput-object p0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .line 202
    invoke-virtual {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->getStage()Lcom/mediatek/ngin3d/Stage;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    .line 203
    invoke-virtual {p0, v6}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setRenderMode(I)V

    .line 204
    return-void
.end method

.method static synthetic access$002(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    .param p1, "x1"    # Z

    .prologue
    .line 105
    iput-boolean p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCharging:Z

    return p1
.end method

.method static synthetic access$100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->updateBatteryLevel()V

    return-void
.end method

.method static synthetic access$1000(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)J
    .locals 2
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-wide v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLastBatteryCheck:J

    return-wide v0
.end method

.method static synthetic access$1002(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;J)J
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    .param p1, "x1"    # J

    .prologue
    .line 105
    iput-wide p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLastBatteryCheck:J

    return-wide p1
.end method

.method static synthetic access$1100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->updateGravity()V

    return-void
.end method

.method static synthetic access$1200(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-boolean v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mIsChargingAnim:Z

    return v0
.end method

.method static synthetic access$1300(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->animateCharging()V

    return-void
.end method

.method static synthetic access$1400(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-boolean v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicroDetection:Z

    return v0
.end method

.method static synthetic access$1500(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->animateBlowing()V

    return-void
.end method

.method static synthetic access$1600(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->animateLight()V

    return-void
.end method

.method static synthetic access$1700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/mage/my3dplant/Joint;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateTask:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    return-object v0
.end method

.method static synthetic access$300(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/ngin3d/ActorNode;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGrowNodes:[Lcom/mediatek/ngin3d/ActorNode;

    return-object v0
.end method

.method static synthetic access$400(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Landroid/media/AudioManager;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioManager:Landroid/media/AudioManager;

    return-object v0
.end method

.method static synthetic access$500(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Quaternion;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    return-object v0
.end method

.method static synthetic access$600(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Vec3;F)V
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    .param p1, "x1"    # Lcom/mediatek/ngin3d/Vec3;
    .param p2, "x2"    # F

    .prologue
    .line 105
    invoke-direct {p0, p1, p2}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->addImpulse(Lcom/mediatek/ngin3d/Vec3;F)V

    return-void
.end method

.method static synthetic access$700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Layer;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    return-object v0
.end method

.method static synthetic access$800(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Layer;
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    return-object v0
.end method

.method static synthetic access$900(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)J
    .locals 2
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 105
    iget-wide v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mElapsedLast:J

    return-wide v0
.end method

.method static synthetic access$1100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    .prologue
    .line 105
    iget-boolean v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBloomDblTap:Z
    return v0
.end method

.method static synthetic access$902(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;J)J
    .locals 1
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    .param p1, "x1"    # J

    .prologue
    .line 105
    iput-wide p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mElapsedLast:J

    return-wide p1
.end method

.method private addImpulse(Lcom/mediatek/ngin3d/Vec3;F)V
.locals 7
.param p1, "impulse"    # Lcom/mediatek/ngin3d/Vec3;
.param p2, "scale"    # F

.prologue
const v4, 0x3c23d70a    # 0.01f

# Night rest - Impulse dämpfen (x0.15) wenn Schalter an
iget-boolean v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNightActive:Z
if-eqz v5, :cond_reduce_skip
const v5, 0x3e19999a    # 0.15f
mul-float/2addr p2, v5
:cond_reduce_skip

    .line 924
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 925
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget v3, p1, Lcom/mediatek/ngin3d/Vec3;->x:F

    mul-float/2addr v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    iput v2, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 926
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Vec3;->y:F

    mul-float/2addr v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    iput v2, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 927
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget v3, p1, Lcom/mediatek/ngin3d/Vec3;->z:F

    mul-float/2addr v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    iput v2, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 924
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 929
    :cond_0
    return-void
.end method

.method private animateBlowing()V
    .locals 9

    .prologue
    const v8, 0x3e4ccccd    # 0.2f

    .line 645
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    if-eqz v3, :cond_1

    .line 646
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBlowTime:F

    add-float/2addr v3, v8

    iput v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBlowTime:F

    .line 647
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBlowTime:F

    float-to-double v4, v3

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    cmpl-double v3, v4, v6

    if-lez v3, :cond_0

    .line 648
    const/4 v3, 0x0

    iput v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBlowTime:F

    .line 651
    :cond_0
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v3}, Landroid/media/MediaRecorder;->getMaxAmplitude()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x4528c000    # 2700.0f

    div-float v0, v3, v4

    .line 652
    .local v0, "amp":F
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v4, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 653
    .local v1, "impulse":Lcom/mediatek/ngin3d/Vec3;
    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    invoke-direct {p0, v1, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->addImpulse(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 655
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v4, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v2

    .line 656
    .local v2, "impulse2":Lcom/mediatek/ngin3d/Vec3;
    mul-float v3, v8, v0

    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBlowTime:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    invoke-direct {p0, v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->addImpulse(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 658
    .end local v0    # "amp":F
    .end local v1    # "impulse":Lcom/mediatek/ngin3d/Vec3;
    .end local v2    # "impulse2":Lcom/mediatek/ngin3d/Vec3;
    :cond_1
    return-void
.end method

.method private animateCharging()V
    .locals 13

    .prologue
    const/4 v12, 0x1

    const-wide v10, 0x3ffe28c7460698c7L    # 1.8849556670552816

    const/4 v9, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 605
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v4

    if-nez v4, :cond_1

    .line 606
    iget-boolean v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCharging:Z

    if-eqz v4, :cond_3

    .line 607
    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    const v5, 0x3d088889

    add-float/2addr v4, v5

    iput v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    .line 608
    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    float-to-double v4, v4

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    cmpl-double v4, v4, v6

    if-lez v4, :cond_0

    .line 609
    const/4 v4, 0x0

    iput v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    .line 615
    :cond_0
    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3ba3d70a    # 0.005f

    mul-float/2addr v4, v5

    add-float v3, v8, v4

    .line 616
    .local v3, "t":F
    new-instance v2, Lcom/mediatek/ngin3d/Scale;

    invoke-direct {v2, v3, v3, v3}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V

    .line 617
    .local v2, "scale":Lcom/mediatek/ngin3d/Scale;
    invoke-direct {p0, v2}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->scaleNodes(Lcom/mediatek/ngin3d/Scale;)V

    .line 619
    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float v0, v4, v5

    .line 620
    .local v0, "angle":F
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v4, v4, v9

    iget-object v4, v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mFold:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v5, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v4, v5, v0}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Vec3;F)Lcom/mediatek/ngin3d/Quaternion;

    .line 621
    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    float-to-double v4, v4

    cmpl-double v4, v4, v10

    if-lez v4, :cond_2

    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    float-to-double v4, v4

    const-wide v6, 0x40141b2f7ba3bcbeL    # 5.026548320645075

    cmpg-double v4, v4, v6

    if-gez v4, :cond_2

    .line 622
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "leaf073"

    const-string v6, "CHARGING"

    invoke-virtual {v4, v5, v6, v12}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 623
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "Cylinder021"

    const-string v6, "CHARGING"

    invoke-virtual {v4, v5, v6, v12}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 624
    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAnimTime:F

    float-to-double v4, v4

    sub-double/2addr v4, v10

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v4, v6

    double-to-float v1, v4

    .line 625
    .local v1, "p":F
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "Cylinder021"

    const-string v6, "CHARGEPHASE"

    invoke-virtual {v4, v5, v6, v1}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    .line 626
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "leaf073"

    const-string v6, "CHARGEPHASE"

    invoke-virtual {v4, v5, v6, v1}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    .line 640
    .end local v0    # "angle":F
    .end local v1    # "p":F
    .end local v2    # "scale":Lcom/mediatek/ngin3d/Scale;
    .end local v3    # "t":F
    :cond_1
    :goto_0
    return-void

    .line 628
    .restart local v0    # "angle":F
    .restart local v2    # "scale":Lcom/mediatek/ngin3d/Scale;
    .restart local v3    # "t":F
    :cond_2
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "Cylinder021"

    const-string v6, "CHARGING"

    invoke-virtual {v4, v5, v6, v9}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 629
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "leaf073"

    const-string v6, "CHARGING"

    invoke-virtual {v4, v5, v6, v9}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 635
    .end local v0    # "angle":F
    .end local v2    # "scale":Lcom/mediatek/ngin3d/Scale;
    .end local v3    # "t":F
    :cond_3
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v4, v4, v9

    iget-object v4, v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mFold:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Quaternion;->idt()Lcom/mediatek/ngin3d/Quaternion;

    .line 636
    new-instance v2, Lcom/mediatek/ngin3d/Scale;

    invoke-direct {v2, v8, v8, v8}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V

    .line 637
    .restart local v2    # "scale":Lcom/mediatek/ngin3d/Scale;
    invoke-direct {p0, v2}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->scaleNodes(Lcom/mediatek/ngin3d/Scale;)V

    goto :goto_0
.end method

.method private animateLight()V
    .locals 14

    .prologue
    .line 684
    new-instance v0, Landroid/text/format/Time;

    invoke-direct {v0}, Landroid/text/format/Time;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    .line 685
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    invoke-virtual {v0}, Landroid/text/format/Time;->setToNow()V

    .line 687
    iget-boolean v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEnableLight:Z

    if-nez v0, :cond_0

    .line 689
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0x9

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    iget v4, v4, Landroid/text/format/Time;->monthDay:I

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    iget v5, v5, Landroid/text/format/Time;->month:I

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    iget v6, v6, Landroid/text/format/Time;->year:I

    invoke-virtual/range {v0 .. v6}, Landroid/text/format/Time;->set(IIIIII)V

    .line 692
    :cond_0
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    iget v0, v0, Landroid/text/format/Time;->hour:I

    mul-int/lit8 v0, v0, 0x3c

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    iget v1, v1, Landroid/text/format/Time;->minute:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3c

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOfDay:Landroid/text/format/Time;

    iget v1, v1, Landroid/text/format/Time;->second:I

    add-int/2addr v0, v1

    int-to-float v10, v0

    .line 693
    .local v10, "timeNow":F
    const v0, 0x47a8c000    # 86400.0f

    div-float v0, v10, v0

    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeOffset:F

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    rem-float v10, v0, v1

    .line 694
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v10, v0

    if-gez v0, :cond_1

    move v0, v10

    :goto_0
    const/high16 v1, 0x40000000    # 2.0f

    mul-float v7, v0, v1

    .line 696
    .local v7, "brightness":F
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightRotation:Lcom/mediatek/ngin3d/Rotation;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightAxis:Lcom/mediatek/ngin3d/Vec3;

    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v2, v10

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/Rotation;->set(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 698
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setIntensity(F)V

    .line 699
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightColour:Lcom/mediatek/ngin3d/Color;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightDusk:Lcom/mediatek/ngin3d/Color;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightDay:Lcom/mediatek/ngin3d/Color;

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v3, v4, v7}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->smoothstep(FFF)F

    move-result v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mix(Lcom/mediatek/ngin3d/Color;Lcom/mediatek/ngin3d/Color;Lcom/mediatek/ngin3d/Color;F)V

    .line 700
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightColour:Lcom/mediatek/ngin3d/Color;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 702
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLightOrigin:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 703
    iget v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    const v1, 0x3c23d70a    # 0.01f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    .line 705
    const/4 v0, 0x4

    new-array v8, v0, [F

    fill-array-data v8, :array_0

    .line 708
    .local v8, "brightnessPeriod":[F
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    const/4 v0, 0x4

    if-ge v9, v0, :cond_2

    .line 709
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    aget-object v0, v0, v9

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {p0, v1, v2, v7}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->smoothstep(FFF)F

    move-result v1

    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    aget v3, v8, v9

    mul-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    .line 710
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    .line 709
    invoke-virtual {v0, v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->setBrightness(F)V

    .line 708
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 694
    .end local v7    # "brightness":F
    .end local v8    # "brightnessPeriod":[F
    .end local v9    # "i":I
    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v10

    goto :goto_0

    .line 712
    .restart local v7    # "brightness":F
    .restart local v8    # "brightnessPeriod":[F
    .restart local v9    # "i":I
    :cond_2
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v1

    .line 713
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v1, v2

    const v2, 0x4089999a    # 4.3f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v2

    const-wide v4, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v2, v4

    .line 714
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41700000    # 15.0f

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v4, v3

    const-wide v12, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v4, v12

    .line 715
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    const v4, 0x40466666    # 3.1f

    mul-float/2addr v3, v4

    .line 712
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->setPosition(FFF)V

    .line 717
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v1

    const-wide v4, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v2, v4

    .line 718
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v1, v2

    const v2, 0x40a66666    # 5.2f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v2

    const-wide v4, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v2, v4

    .line 719
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41700000    # 15.0f

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v4, v3

    const-wide v12, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v4, v12

    .line 720
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    const v4, 0x404ccccd    # 3.2f

    mul-float/2addr v3, v4

    .line 717
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->setPosition(FFF)V

    .line 722
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v1

    const-wide v4, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v2, v4

    .line 723
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    .line 724
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41700000    # 15.0f

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v4, v3

    const-wide v12, 0x4002666666666666L    # 2.3

    mul-double/2addr v4, v12

    .line 725
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v3, v4

    .line 722
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->setPosition(FFF)V

    .line 727
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v1

    const-wide v4, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v2, v4

    .line 728
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v1, v2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v2, v2

    const-wide v4, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v2, v4

    .line 729
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41700000    # 15.0f

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyTime:F

    float-to-double v4, v3

    const-wide v12, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v4, v12

    .line 730
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v3, v4

    const/high16 v4, 0x40200000    # 2.5f

    mul-float/2addr v3, v4

    .line 727
    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->setPosition(FFF)V

    .line 732
    return-void

    .line 705
    nop

    :array_0
    .array-data 4
        0x40133333    # 2.3f
        0x400ccccd    # 2.2f
        0x4021eb85    # 2.53f
        0x40147ae1    # 2.32f
    .end array-data
.end method

.method private loadPlant(Ljava/lang/String;)V
    .locals 29
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 986
    new-instance v21, Ljava/util/ArrayList;

    invoke-direct/range {v21 .. v21}, Ljava/util/ArrayList;-><init>()V

    .line 989
    .local v21, "joints":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/mage/my3dplant/Joint;>;"
    :try_start_0
    new-instance v16, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    .line 990
    invoke-virtual {v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    move-object/from16 v0, p1

    invoke-virtual {v5, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v16

    invoke-direct {v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 994
    .local v16, "br":Ljava/io/BufferedReader;
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v22

    .local v22, "line":Ljava/lang/String;
    if-eqz v22, :cond_2

    .line 995
    const-string v4, ","

    move-object/from16 v0, v22

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 996
    .local v15, "ar":[Ljava/lang/String;
    const/4 v4, 0x0

    aget-object v4, v15, v4

    invoke-static {v4}, Lcom/mediatek/ngin3d/Glo3D;->createFromAsset(Ljava/lang/String;)Lcom/mediatek/ngin3d/Glo3D;

    move-result-object v4

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    .line 997
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    const/4 v5, 0x1

    new-array v5, v5, [Lcom/mediatek/ngin3d/Actor;

    const/4 v13, 0x0

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    aput-object v14, v5, v13

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 998
    array-length v4, v15

    const/4 v5, 0x1

    if-le v4, v5, :cond_0

    const/4 v4, 0x1

    aget-object v4, v15, v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 999
    const/4 v4, 0x1

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v25

    .line 1000
    .local v25, "s":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    new-instance v5, Lcom/mediatek/ngin3d/Scale;

    move/from16 v0, v25

    move/from16 v1, v25

    move/from16 v2, v25

    invoke-direct {v5, v0, v1, v2}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Glo3D;->setScale(Lcom/mediatek/ngin3d/Scale;)V

    .line 1002
    .end local v25    # "s":F
    :cond_0
    array-length v4, v15

    const/4 v5, 0x2

    if-le v4, v5, :cond_1

    const/4 v4, 0x2

    aget-object v4, v15, v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1003
    const/4 v4, 0x2

    aget-object v4, v15, v4

    invoke-static {v4}, Lcom/mediatek/ngin3d/Glo3D;->createFromAsset(Ljava/lang/String;)Lcom/mediatek/ngin3d/Glo3D;

    move-result-object v18

    .line 1004
    .local v18, "floor":Lcom/mediatek/ngin3d/Glo3D;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    const/4 v5, 0x1

    new-array v5, v5, [Lcom/mediatek/ngin3d/Actor;

    const/4 v13, 0x0

    aput-object v18, v5, v13

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 1006
    .end local v18    # "floor":Lcom/mediatek/ngin3d/Glo3D;
    :cond_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "Plane001"

    const-string v13, "M_SELF_ILLUMINATION"

    const/4 v14, 0x0

    invoke-virtual {v4, v5, v13, v14}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    .line 1008
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 1009
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "Plane001"

    const-string v13, "M_DIFFUSE_TEXTURE"

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    .line 1010
    invoke-static {v14}, Lcom/mediatek/mage/my3dplant/My3dPlantUtil;->getAssetImageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1009
    invoke-virtual {v4, v5, v13, v14}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1015
    .end local v15    # "ar":[Ljava/lang/String;
    :cond_2
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v22

    if-eqz v22, :cond_4

    .line 1016
    const-string v4, ","

    move-object/from16 v0, v22

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v26

    .line 1017
    .local v26, "shadow_nodes":[Ljava/lang/String;
    move-object/from16 v0, v26

    array-length v5, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v5, :cond_4

    aget-object v24, v26, v4

    .line 1018
    .local v24, "node":Ljava/lang/String;
    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_3

    .line 1019
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v14, "shadow.mat"

    move-object/from16 v0, v24

    invoke-virtual {v13, v0, v14}, Lcom/mediatek/ngin3d/Glo3D;->setMaterial(Ljava/lang/String;Ljava/lang/String;)V

    .line 1020
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v14, "T_SHADOW_PLANE_NORMAL"

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->FLOOR_PLANE_NORMAL:Lcom/mediatek/ngin3d/Vec3;

    move-object/from16 v28, v0

    move-object/from16 v0, v24

    move-object/from16 v1, v28

    invoke-virtual {v13, v0, v14, v1}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V

    .line 1022
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v14, "T_SHADOW_PLANE_DISTANCE"

    const v28, -0x4151eb85    # -0.34f

    move-object/from16 v0, v24

    move/from16 v1, v28

    invoke-virtual {v13, v0, v14, v1}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    .line 1017
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1027
    .end local v24    # "node":Ljava/lang/String;
    .end local v26    # "shadow_nodes":[Ljava/lang/String;
    :cond_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "leaf073"

    const-string v13, "leaf.mat"

    invoke-virtual {v4, v5, v13}, Lcom/mediatek/ngin3d/Glo3D;->setMaterial(Ljava/lang/String;Ljava/lang/String;)V

    .line 1028
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "Cylinder021"

    const-string v13, "leaf.mat"

    invoke-virtual {v4, v5, v13}, Lcom/mediatek/ngin3d/Glo3D;->setMaterial(Ljava/lang/String;Ljava/lang/String;)V

    .line 1029
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "leaf073"

    const-string v13, "M_EMISSIVE_TEXTURE"

    const-string v14, "perlin_noise.png"

    invoke-virtual {v4, v5, v13, v14}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1030
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v5, "leaf073"

    const-string v13, "M_SELF_ILLUMINATION"

    const v14, 0x3ecccccd    # 0.4f

    invoke-virtual {v4, v5, v13, v14}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    .line 1032
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v22

    if-eqz v22, :cond_5

    .line 1033
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 1034
    const-string v4, ","

    move-object/from16 v0, v22

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 1035
    .restart local v15    # "ar":[Ljava/lang/String;
    array-length v4, v15

    new-array v4, v4, [Lcom/mediatek/ngin3d/ActorNode;

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGrowNodes:[Lcom/mediatek/ngin3d/ActorNode;

    .line 1036
    const/16 v19, 0x0

    .local v19, "i":I
    :goto_1
    array-length v4, v15

    move/from16 v0, v19

    if-ge v0, v4, :cond_5

    .line 1037
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGrowNodes:[Lcom/mediatek/ngin3d/ActorNode;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    aget-object v13, v15, v19

    invoke-virtual {v5, v13}, Lcom/mediatek/ngin3d/Glo3D;->getNode(Ljava/lang/String;)Lcom/mediatek/ngin3d/ActorNode;

    move-result-object v5

    aput-object v5, v4, v19

    .line 1036
    add-int/lit8 v19, v19, 0x1

    goto :goto_1

    .line 1042
    .end local v15    # "ar":[Ljava/lang/String;
    .end local v19    # "i":I
    :cond_5
    const/16 v20, 0x0

    .line 1043
    .local v20, "joint":I
    new-instance v23, Ljava/util/HashMap;

    invoke-direct/range {v23 .. v23}, Ljava/util/HashMap;-><init>()V

    .line 1044
    .local v23, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lcom/mediatek/mage/my3dplant/Joint;>;"
    :goto_2
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v22

    if-eqz v22, :cond_9

    .line 1045
    const-string v4, ","

    move-object/from16 v0, v22

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 1046
    .restart local v15    # "ar":[Ljava/lang/String;
    const/4 v4, 0x2

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    .line 1047
    .local v6, "x":F
    const/4 v4, 0x3

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    .line 1048
    .local v7, "y":F
    const/4 v4, 0x4

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    .line 1049
    .local v8, "z":F
    const/4 v4, 0x5

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    .line 1050
    .local v9, "a":F
    const/4 v4, 0x6

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v10

    .line 1051
    .local v10, "b":F
    const/4 v4, 0x7

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v11

    .line 1052
    .local v11, "c":F
    const/16 v4, 0x8

    aget-object v4, v15, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v12

    .line 1053
    .local v12, "d":F
    const/16 v27, 0x2

    .line 1054
    .local v27, "type":I
    const/4 v4, 0x0

    aget-object v4, v15, v4

    const-string v5, "leaf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 1055
    const/16 v27, 0x0

    .line 1059
    :cond_6
    :goto_3
    new-instance v3, Lcom/mediatek/mage/my3dplant/Joint;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const/4 v5, 0x0

    aget-object v5, v15, v5

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Glo3D;->getNode(Ljava/lang/String;)Lcom/mediatek/ngin3d/ActorNode;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v5, v15, v5

    move-object/from16 v0, v23

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/mage/my3dplant/Joint;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v13, v13, v27

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    invoke-direct/range {v3 .. v14}, Lcom/mediatek/mage/my3dplant/Joint;-><init>(Lcom/mediatek/ngin3d/ActorNode;Lcom/mediatek/mage/my3dplant/Joint;FFFFFFFLcom/mediatek/mage/my3dplant/Joint$JointPhysics;Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;)V

    .line 1061
    .local v3, "j":Lcom/mediatek/mage/my3dplant/Joint;
    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1063
    const/4 v4, 0x0

    aget-object v4, v15, v4

    move-object/from16 v0, v23

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1065
    if-nez v20, :cond_7

    .line 1066
    new-instance v4, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v4, v9, v10, v11, v12}, Lcom/mediatek/ngin3d/Quaternion;-><init>(FFFF)V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mOriginalRootRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 1069
    :cond_7
    add-int/lit8 v20, v20, 0x1

    .line 1070
    goto/16 :goto_2

    .line 1056
    .end local v3    # "j":Lcom/mediatek/mage/my3dplant/Joint;
    :cond_8
    const/4 v4, 0x0

    aget-object v4, v15, v4

    const-string v5, "branch"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    if-eqz v4, :cond_6

    .line 1057
    const/16 v27, 0x1

    goto :goto_3

    .line 1071
    .end local v6    # "x":F
    .end local v7    # "y":F
    .end local v8    # "z":F
    .end local v9    # "a":F
    .end local v10    # "b":F
    .end local v11    # "c":F
    .end local v12    # "d":F
    .end local v15    # "ar":[Ljava/lang/String;
    .end local v16    # "br":Ljava/io/BufferedReader;
    .end local v20    # "joint":I
    .end local v22    # "line":Ljava/lang/String;
    .end local v23    # "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Lcom/mediatek/mage/my3dplant/Joint;>;"
    .end local v27    # "type":I
    :catch_0
    move-exception v17

    .line 1072
    .local v17, "e":Ljava/io/IOException;
    invoke-virtual/range {v17 .. v17}, Ljava/io/IOException;->printStackTrace()V

    .line 1075
    .end local v17    # "e":Ljava/io/IOException;
    :cond_9
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Lcom/mediatek/mage/my3dplant/Joint;

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    .line 1076
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1077
    return-void
.end method

.method private mix(Lcom/mediatek/ngin3d/Color;Lcom/mediatek/ngin3d/Color;Lcom/mediatek/ngin3d/Color;F)V
    .locals 3
    .param p1, "result"    # Lcom/mediatek/ngin3d/Color;
    .param p2, "c1"    # Lcom/mediatek/ngin3d/Color;
    .param p3, "c2"    # Lcom/mediatek/ngin3d/Color;
    .param p4, "t"    # F

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 678
    sub-float v0, v2, p4

    iget v1, p2, Lcom/mediatek/ngin3d/Color;->red:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v1, p3, Lcom/mediatek/ngin3d/Color;->red:I

    int-to-float v1, v1

    mul-float/2addr v1, p4

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Lcom/mediatek/ngin3d/Color;->red:I

    .line 679
    sub-float v0, v2, p4

    iget v1, p2, Lcom/mediatek/ngin3d/Color;->green:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v1, p3, Lcom/mediatek/ngin3d/Color;->green:I

    int-to-float v1, v1

    mul-float/2addr v1, p4

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Lcom/mediatek/ngin3d/Color;->green:I

    .line 680
    sub-float v0, v2, p4

    iget v1, p2, Lcom/mediatek/ngin3d/Color;->blue:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v1, p3, Lcom/mediatek/ngin3d/Color;->blue:I

    int-to-float v1, v1

    mul-float/2addr v1, p4

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Lcom/mediatek/ngin3d/Color;->blue:I

    .line 681
    return-void
.end method

.method private saturate(F)F
    .locals 2
    .param p1, "t"    # F

    .prologue
    .line 669
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private scaleNodes(Lcom/mediatek/ngin3d/Scale;)V
    .locals 4
    .param p1, "scale"    # Lcom/mediatek/ngin3d/Scale;

    .prologue
    .line 932
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 933
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mPhysics:Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    if-ne v1, v2, :cond_0

    .line 934
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mActorNode:Lcom/mediatek/ngin3d/ActorNode;

    invoke-virtual {v1, p1}, Lcom/mediatek/ngin3d/ActorNode;->setScale(Lcom/mediatek/ngin3d/Scale;)V

    .line 932
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 937
    :cond_1
    return-void
.end method

.method private setMicUnsupported()V
    .locals 1

    .prologue
    .line 918
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    .line 919
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    .line 920
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicUnsupported:Z

    .line 921
    return-void
.end method

.method private slideToDampValue(F)F
    .locals 6
    .param p1, "slide"    # F

    .prologue
    .line 1088
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    const/high16 v4, 0x40000000    # 2.0f

    sub-float v4, p1, v4

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    sub-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method private smoothstep(FFF)F
    .locals 2
    .param p1, "edge0"    # F
    .param p2, "edge1"    # F
    .param p3, "t"    # F

    .prologue
    .line 673
    sub-float v0, p3, p1

    sub-float v1, p2, p1

    div-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->saturate(F)F

    move-result p3

    .line 674
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, p3

    mul-float/2addr v0, p3

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p3

    mul-float/2addr v1, p3

    mul-float/2addr v1, p3

    sub-float/2addr v0, v1

    return v0
.end method

.method private updateBatteryLevel()V
    .locals 14

    .prologue
    const/4 v13, -0x1

    const v10, 0x3f0a3d71    # 0.54f

    const v12, 0x3dcccccd    # 0.1f

    const/4 v11, 0x1

    const/4 v7, 0x0

    .line 498
    new-instance v3, Landroid/content/IntentFilter;

    const-string v8, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v3, v8}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 499
    .local v3, "ifilter":Landroid/content/IntentFilter;
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-virtual {v8}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v9, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v2

    .line 500
    .local v2, "batteryStatus":Landroid/content/Intent;
    const-string v8, "level"

    invoke-virtual {v2, v8, v13}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 501
    .local v5, "lvl":I
    const-string v8, "scale"

    invoke-virtual {v2, v8, v13}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 503
    .local v6, "scale":I
    int-to-float v8, v5

    int-to-float v9, v6

    div-float v1, v8, v9

    .line 506
    .local v1, "batteryPct":F
    const/high16 v8, 0x3f000000    # 0.5f

    cmpl-float v8, v1, v8

    if-lez v8, :cond_0

    .line 507
    const/4 v0, 0x0

    .line 516
    .local v0, "batteryLevel":I
    :goto_0
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v8, v8, v11

    iput v10, v8, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 517
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v8, v8, v7

    iput v10, v8, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 518
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    const/4 v9, 0x2

    aget-object v8, v8, v9

    const v9, 0x3ecccccd    # 0.4f

    iput v9, v8, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 519
    iget-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCharging:Z

    if-eqz v8, :cond_3

    move v4, v7

    .line 520
    .local v4, "level":I
    :goto_1
    iget-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCharging:Z

    if-eqz v8, :cond_4

    if-ne v0, v11, :cond_4

    .line 521
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v9, "leaf073"

    const-string v10, "CHARGING"

    invoke-virtual {v8, v9, v10, v11}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 522
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v9, "Cylinder021"

    const-string v10, "CHARGING"

    invoke-virtual {v8, v9, v10, v11}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 527
    :goto_2
    packed-switch v4, :pswitch_data_0

    .line 544
    :goto_3
    return-void

    .line 508
    .end local v0    # "batteryLevel":I
    .end local v4    # "level":I
    :cond_0
    const v8, 0x3e99999a    # 0.3f

    cmpl-float v8, v1, v8

    if-lez v8, :cond_1

    .line 509
    const/4 v0, 0x1

    .restart local v0    # "batteryLevel":I
    goto :goto_0

    .line 510
    .end local v0    # "batteryLevel":I
    :cond_1
    cmpl-float v8, v1, v12

    if-lez v8, :cond_2

    .line 511
    const/4 v0, 0x2

    .restart local v0    # "batteryLevel":I
    goto :goto_0

    .line 513
    .end local v0    # "batteryLevel":I
    :cond_2
    const/4 v0, 0x3

    .restart local v0    # "batteryLevel":I
    goto :goto_0

    :cond_3
    move v4, v0

    .line 519
    goto :goto_1

    .line 524
    .restart local v4    # "level":I
    :cond_4
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v9, "leaf073"

    const-string v10, "CHARGING"

    invoke-virtual {v8, v9, v10, v7}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 525
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v9, "Cylinder021"

    const-string v10, "CHARGING"

    invoke-virtual {v8, v9, v10, v7}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_2

    .line 529
    :pswitch_0
    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v8, "leaf073"

    const-string v9, "M_DIFFUSE_TEXTURE"

    const-string v10, "leaf_A_01_.png"

    invoke-virtual {v7, v8, v9, v10}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 532
    :pswitch_1
    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v8, "leaf073"

    const-string v9, "M_DIFFUSE_TEXTURE"

    const-string v10, "leaf_A_02_.png"

    invoke-virtual {v7, v8, v9, v10}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 535
    :pswitch_2
    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v8, "leaf073"

    const-string v9, "M_DIFFUSE_TEXTURE"

    const-string v10, "leaf_A_03_.png"

    invoke-virtual {v7, v8, v9, v10}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 538
    :pswitch_3
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v8, v8, v11

    iput v12, v8, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 539
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    aget-object v7, v8, v7

    iput v12, v7, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 540
    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    iput v12, v7, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 541
    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v8, "leaf073"

    const-string v9, "M_DIFFUSE_TEXTURE"

    const-string v10, "leaf_A_03_.png"

    invoke-virtual {v7, v8, v9, v10}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 527
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private updateGravity()V
    .locals 9

    .prologue
    const/high16 v8, 0x3f000000    # 0.5f

    .line 587
    const/high16 v0, 0x3f000000    # 0.5f

    .line 588
    .local v0, "alpha":F
    const/high16 v1, 0x3f000000    # 0.5f

    .line 590
    .local v1, "beta":F
    new-instance v3, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v3}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    .line 591
    .local v3, "modifiedGravity":Lcom/mediatek/ngin3d/Vec3;
    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSceneGravity:Lcom/mediatek/ngin3d/Vec3;

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPullRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGravityOffset:Lcom/mediatek/ngin3d/Vec3;

    .line 592
    invoke-virtual {v6, v7}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v6

    .line 591
    invoke-static {v3, v5, v6}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToSumOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 593
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    iget v5, v3, Lcom/mediatek/ngin3d/Vec3;->x:F

    neg-float v5, v5

    iget v6, v3, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget v7, v3, Lcom/mediatek/ngin3d/Vec3;->y:F

    neg-float v7, v7

    invoke-direct {v4, v5, v6, v7}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 595
    .local v4, "newGrav":Lcom/mediatek/ngin3d/Vec3;
    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    iget-object v2, v5, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mGravity:Lcom/mediatek/ngin3d/Vec3;

    .line 597
    .local v2, "gravity":Lcom/mediatek/ngin3d/Vec3;
    iget v5, v2, Lcom/mediatek/ngin3d/Vec3;->x:F

    mul-float/2addr v5, v8

    iget v6, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v2, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 598
    iget v5, v2, Lcom/mediatek/ngin3d/Vec3;->y:F

    mul-float/2addr v5, v8

    iget v6, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v2, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 599
    iget v5, v2, Lcom/mediatek/ngin3d/Vec3;->z:F

    mul-float/2addr v5, v8

    iget v6, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v2, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 600
    return-void
.end method

.method private updateRootRotation()V
    .locals 4

    .prologue
    .line 1080
    new-instance v0, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    .line 1081
    .local v0, "r":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mOriginalRootRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 1082
    new-instance v1, Lcom/mediatek/ngin3d/Quaternion;

    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Z_AXIS:Lcom/mediatek/ngin3d/Vec3;

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mXRot:F

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/Quaternion;-><init>(Lcom/mediatek/ngin3d/Vec3;F)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 1083
    new-instance v1, Lcom/mediatek/ngin3d/Quaternion;

    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mYRot:F

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/Quaternion;-><init>(Lcom/mediatek/ngin3d/Vec3;F)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 1084
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNodes:[Lcom/mediatek/mage/my3dplant/Joint;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1, v0}, Lcom/mediatek/mage/my3dplant/Joint;->setRotation(Lcom/mediatek/ngin3d/Quaternion;)V

    .line 1085
    return-void
.end method


# virtual methods
.method public checkAudioPermission()V
    .locals 4

    .prologue
    .line 380
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1




    .line 389
    :cond_0
    const-string v1, "My3dPlant-WService"

    const-string v2, "Audio permission is granted"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioPermission:Z

    .line 391
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "audio_permission"

    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioPermission:Z

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .prologue
    .line 548
    return-void
.end method

.method public onCreate(Landroid/view/SurfaceHolder;)V
    .locals 14
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .prologue
    const/16 v13, 0xff

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 235
    const-string v3, "My3dPlant-WService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCreate: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onCreate(Landroid/view/SurfaceHolder;)V

    .line 238
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-static {v3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    .line 240

    .line 242
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-virtual {v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBatInfoReceiver:Landroid/content/BroadcastReceiver;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 246
    new-instance v3, Landroid/view/GestureDetector;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGesturelistener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-direct {v3, v4}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGestureDetector:Landroid/view/GestureDetector;

    .line 247
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGestureDetector:Landroid/view/GestureDetector;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGesturelistener:Landroid/view/GestureDetector$SimpleOnGestureListener;

    invoke-virtual {v3, v4}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    .line 249
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-virtual {v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "900027181"

    nop

    .line 251
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    const-string v4, "window"

    invoke-virtual {v3, v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    .line 252
    .local v2, "wm":Landroid/view/WindowManager;
    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDisplay:Landroid/view/Display;

    .line 255
    new-instance v3, Lcom/mediatek/ngin3d/Vec3;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, -0x40800000    # -1.0f

    invoke-direct {v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->CAMERA_TARGET:Lcom/mediatek/ngin3d/Vec3;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->CAMERA_POSITION:Lcom/mediatek/ngin3d/Vec3;

    .line 256
    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Vec3;->subtract(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v4

    sget-object v5, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    sget-object v6, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    .line 255
    invoke-static {v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Rotation;->pointAt(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Rotation;

    move-result-object v0

    .line 258
    .local v0, "cameraRot":Lcom/mediatek/ngin3d/Rotation;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 268
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    const-string v4, "sensor"

    invoke-virtual {v3, v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/SensorManager;

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    .line 271
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v3, v10}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAccelerometer:Landroid/hardware/Sensor;

    .line 273
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    const-string v4, "audio"

    invoke-virtual {v3, v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioManager;

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioManager:Landroid/media/AudioManager;

    .line 275
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v3, v10}, Lcom/mediatek/ngin3d/Layer;->setProjectionMode(I)V

    .line 276
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    const v4, 0x3dcccccd    # 0.1f

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 277
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 278
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    const v4, 0x41bf3333    # 23.9f

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraFov(F)V

    .line 279
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->CAMERA_POSITION:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 280
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v3, v0}, Lcom/mediatek/ngin3d/Layer;->setCameraRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 282
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v3, v10}, Lcom/mediatek/ngin3d/Layer;->setProjectionMode(I)V

    .line 283
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    const v4, 0x3dcccccd    # 0.1f

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 284
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 285
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    const v4, 0x41bf3333    # 23.9f

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraFov(F)V

    .line 286
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->CAMERA_POSITION:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 287
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v3, v0}, Lcom/mediatek/ngin3d/Layer;->setCameraRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 289
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v1}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    .line 290
    .local v1, "unitRot":Lcom/mediatek/ngin3d/Vec3;
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v4, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v1, v3, v4}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToProductOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 292
    sget-object v3, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v1, v3}, Lcom/mediatek/ngin3d/Vec3;->dotProduct(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)F

    move-result v3

    invoke-virtual {v1, v3, v1}, Lcom/mediatek/ngin3d/Vec3;->subtract(FLcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 293
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPullRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v4, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v3, v4, v1}, Lcom/mediatek/mage/my3dplant/MathUtil;->setQuaternionFromTo(Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Quaternion;

    .line 295
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    new-array v4, v11, [Lcom/mediatek/ngin3d/Actor;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    aput-object v5, v4, v9

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    aput-object v5, v4, v10

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Stage;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 298
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    new-instance v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    const-string v5, "Leaf"

    const v6, 0x3dcccccd    # 0.1f

    const v7, 0x3f0a3d71    # 0.54f

    const v8, 0x3f6ed917    # 0.933f

    .line 299
    invoke-direct {p0, v8}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->slideToDampValue(F)F

    move-result v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;-><init>(Ljava/lang/String;FFF)V

    aput-object v4, v3, v9

    .line 300
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    new-instance v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    const-string v5, "Branch"

    const v6, 0x3d99999a    # 0.075f

    const v7, 0x3f0a3d71    # 0.54f

    const v8, 0x3f245a1d    # 0.642f

    .line 301
    invoke-direct {p0, v8}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->slideToDampValue(F)F

    move-result v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;-><init>(Ljava/lang/String;FFF)V

    aput-object v4, v3, v10

    .line 302
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPhysics:[Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    new-instance v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    const-string v5, "Trunk"

    const v6, 0x3d99999a    # 0.075f

    const v7, 0x3ecccccd    # 0.4f

    const/high16 v8, 0x3f000000    # 0.5f

    .line 303
    invoke-direct {p0, v8}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->slideToDampValue(F)F

    move-result v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;-><init>(Ljava/lang/String;FFF)V

    aput-object v4, v3, v11

    .line 305
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-virtual {v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050001

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDefaultColor:Ljava/lang/String;

    .line 306
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v4, "bgColor"

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDefaultColor:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    .line 307
    const-string v3, "My3dPlant-WService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCreate - Current bg color: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    const-string v3, "my_3d_plant.txt"

    invoke-direct {p0, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->loadPlant(Ljava/lang/String;)V

    .line 311
    new-instance v3, Lcom/mediatek/ngin3d/Light;

    invoke-direct {v3}, Lcom/mediatek/ngin3d/Light;-><init>()V

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    .line 312
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Light;->setTypePoint()V

    .line 313
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v3, v9}, Lcom/mediatek/ngin3d/Light;->setIsAttenuated(Z)V

    .line 314
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    new-instance v4, Lcom/mediatek/ngin3d/Color;

    invoke-direct {v4, v13, v13, v13, v13}, Lcom/mediatek/ngin3d/Color;-><init>(IIII)V

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Light;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 315
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v3, v12}, Lcom/mediatek/ngin3d/Light;->setIntensity(F)V

    .line 316
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    new-instance v4, Lcom/mediatek/ngin3d/Point;

    const v5, 0x41773333    # 15.45f

    const/high16 v6, 0x42ca0000    # 101.0f

    const v7, 0x3f451eb8    # 0.77f

    invoke-direct {v4, v5, v6, v7}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Light;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 317
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    new-array v4, v10, [Lcom/mediatek/ngin3d/Actor;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLight:Lcom/mediatek/ngin3d/Light;

    aput-object v5, v4, v9

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 319
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v4, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v5, Lcom/mediatek/ngin3d/Point;

    const/high16 v6, 0x42080000    # 34.0f

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v5, v12, v6, v7}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-direct {v4, p0, v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Point;)V

    aput-object v4, v3, v9

    .line 320
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v4, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v5, Lcom/mediatek/ngin3d/Point;

    const/high16 v6, -0x3fc00000    # -3.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {v5, v6, v7, v12}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-direct {v4, p0, v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Point;)V

    aput-object v4, v3, v10

    .line 321
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v4, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v5, Lcom/mediatek/ngin3d/Point;

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v7, -0x3f800000    # -4.0f

    invoke-direct {v5, v12, v6, v7}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-direct {v4, p0, v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Point;)V

    aput-object v4, v3, v11

    .line 322
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflies:[Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    const/4 v4, 0x3

    new-instance v5, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;

    new-instance v6, Lcom/mediatek/ngin3d/Point;

    const/high16 v7, -0x40000000    # -2.0f

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, -0x40800000    # -1.0f

    invoke-direct {v6, v7, v8, v9}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-direct {v5, p0, v6}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Point;)V

    aput-object v5, v3, v4

    .line 324
    const/4 v3, 0x0

    iput v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mXRot:F

    .line 325
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->updateRootRotation()V

    .line 327
    new-array v3, v11, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mRotAnim:Landroid/animation/ValueAnimator;

    .line 328
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mRotAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x3e8

    invoke-virtual {v3, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 329
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mRotAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$3;

    invoke-direct {v4, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$3;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 336
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mRotAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    .line 338
    new-array v3, v11, [F

    fill-array-data v3, :array_1

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    .line 339
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x9c4

    invoke-virtual {v3, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 340
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$4;

    invoke-direct {v4, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$4;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 350
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    .line 352
    new-array v3, v11, [F

    fill-array-data v3, :array_2

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    .line 353
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v4, 0x2ee

    invoke-virtual {v3, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 354
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 355
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;

    invoke-direct {v4, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 370
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    .line 372
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->animateLight()V

    .line 374
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mElapsedLast:J

    .line 375
    iget-wide v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mElapsedLast:J

    iput-wide v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLastBatteryCheck:J

    .line 376
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateTask:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    return-void

    .line 327
    :array_0
    .array-data 4
        0x43200000    # 160.0f
        0x0
    .end array-data

    .line 338
    :array_1
    .array-data 4
        0x3c23d70a    # 0.01f
        0x3f800000    # 1.0f
    .end array-data

    .line 352
    :array_2
    .array-data 4
        0x0
        0x40c90fdb
    .end array-data
.end method

.method public onDestroy()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 417
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDestroy: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-virtual {v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBatInfoReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 421
    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBatInfoReceiver:Landroid/content/BroadcastReceiver;

    .line 424
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mRotAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 425
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 426
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 427
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mRotAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 428
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScaleAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 429
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 431
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 432
    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    .line 433
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 435
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    if-eqz v1, :cond_0

    .line 437
    :try_start_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->stop()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 446
    :goto_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->release()V

    .line 447
    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    .line 448
    const-string v1, "My3dPlant-WService"

    const-string v2, "onDestroy: release microphone"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    :cond_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Stage;->removeAll()V

    .line 453
    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDisplay:Landroid/view/Display;

    .line 454
    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAccelerometer:Landroid/hardware/Sensor;

    .line 455
    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioManager:Landroid/media/AudioManager;

    .line 456
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onDestroy()V

    .line 457
    return-void

    .line 438
    :catch_0
    move-exception v0

    .line 439
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onDestroy: microphone stop error: IllegalStateException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 440
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v0

    .line 441
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onDestroy: microphone stop error: RuntimeException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 442
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_2
    move-exception v0

    .line 443
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onDestroy: microphone stop error: Exception"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onOffsetsChanged(FFFFII)V
    .locals 6
    .param p1, "xOffset"    # F
    .param p2, "yOffset"    # F
    .param p3, "xOffsetStep"    # F
    .param p4, "yOffsetStep"    # F
    .param p5, "xPixels"    # I
    .param p6, "yPixels"    # I

    .prologue
    .line 980
    # mXRot aus Bruchteil des xOffset: frac = xOffset - Math.round(xOffset)
    invoke-static {p1}, Ljava/lang/Math;->round(F)I
    move-result v0
    int-to-float v0, v0
    sub-float/2addr v0, p1          # v0 = frac(xOffset) in [-0.5 .. 0.5]

    const/high16 v1, 0x43b40000     # 360.0f
    mul-float/2addr v0, v1          # v0 = frac * 360.0f

    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMotionSensitivity:F
    mul-float/2addr v0, v1          # v0 = mXRot
    iput v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mXRot:F

    # swipeSpin-Schalter (aus S1) bleibt: aus -> mXRot = 0
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    const-string v1, "swipeSpin"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    move v4, v3                     # Kopie für Debug-Log
    if-nez v3, :cond_keep

    const/4 v0, 0x0
    iput v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mXRot:F

    sget-object v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    const-string v1, "onOffsetsChanged: swipeSpin disabled -> mXRot=0"
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_keep
    .line 981
    iget-boolean v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLockRotation:Z
    if-eqz v5, :cond_lock_skip
    const/4 v0, 0x0
    iput v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mXRot:F
    :cond_lock_skip
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->updateRootRotation()V

    # NEU: Debug-Log onOffsetsChanged: xOffset=.. mXRot=.. swipeSpin=..
    .line 982
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "onOffsetsChanged: xOffset="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " mXRot="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mXRot:F
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " swipeSpin="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " lock="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    return-void
.end method

.method public onPause()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 878
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onPause: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onPause()V

    .line 880
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    .line 881
    const-string v1, "My3dPlant-WService"

    const-string v2, "MicroDetection - Dance animation off"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 882
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-lt v1, v2, :cond_3

    .line 883
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->pause()V

    .line 889
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_1

    .line 890
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 893
    :cond_1
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 895
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    if-eqz v1, :cond_2

    .line 897
    :try_start_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->stop()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 906
    :goto_1
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->release()V

    .line 907
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    .line 908
    const-string v1, "My3dPlant-WService"

    const-string v2, "onPause: release microphone"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    :cond_2
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGravityOffset:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v1, v4, v4, v4}, Lcom/mediatek/ngin3d/Vec3;->set(FFF)V

    .line 914
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mExtraDamping:F

    .line 915
    return-void

    .line 885
    :cond_3
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    goto :goto_0

    .line 898
    :catch_0
    move-exception v0

    .line 899
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onPause: microphone stop error: IllegalStateException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 900
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v0

    .line 901
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onPause: microphone stop error: RuntimeException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 902
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_2
    move-exception v0

    .line 903
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onPause: microphone stop error: Exception"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public onResume()V
    .locals 14

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 786
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResume: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onResume()V

    .line 789
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v2, "audio_permission"

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioPermission:Z

    .line 790
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v2, "enableLight"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEnableLight:Z

    .line 791
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v2, "chargingAnim"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mIsChargingAnim:Z

    .line 792
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v2, "microDetection"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicroDetection:Z

    .line 792
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    const-string v2, "nightRest"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNightRest:Z

    .line 793
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v1
    const/16 v2, 0xb
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I
    move-result v1
    const/16 v2, 0x16
    if-ge v1, v2, :cond_night_rest_on
    const/16 v2, 0x6
    if-lt v1, v2, :cond_night_rest_on
    const/4 v2, 0x0
    iput-boolean v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNightActive:Z
    goto :cond_night_rest_done
:cond_night_rest_on
    const/4 v2, 0x1
    iput-boolean v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNightActive:Z
:cond_night_rest_done

    .line 793
    sget-object v2, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Night rest: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-boolean v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNightRest:Z
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " active="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-boolean v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mNightActive:Z
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    const-string v2, "lockRotation"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLockRotation:Z

    sget-object v2, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Lock rotation: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-boolean v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLockRotation:Z
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    const-string v2, "bloomDblTap"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBloomDblTap:Z

    sget-object v2, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Double-tap bloom: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-boolean v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBloomDblTap:Z
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    # Touch-Gate deaktiviert (Nutzerwunsch TR1): mTouchGate immer false
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchGate:Z

    .line 794
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    const-string v2, "touchArea"
    const/high16 v3, 0x3f000000    # 0.5f
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    move-result v1
    iput v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F

    .line 795
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v2, "motionSensitivity"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMotionSensitivity:F

    .line 794
    # === BOX1: showTouchArea-Pref (Default true), Bildschirmgroesse, Box-Actor ===
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    const-string v2, "showTouchArea"
    const/4 v3, 0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mShowTouchArea:Z

    # mScreenW/mScreenH aus DisplayMetrics
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScreenW:I
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    iput v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScreenH:I

    # Box-Actor aus Asset lazily erzeugen
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxActor:Lcom/mediatek/ngin3d/Image;
    if-nez v1, :box1_skip_create
    const-string v1, "touch_box.png"
    invoke-static {v1}, Lcom/mediatek/ngin3d/Image;->createFromAsset(Ljava/lang/String;)Lcom/mediatek/ngin3d/Image;
    move-result-object v1
    iput-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxActor:Lcom/mediatek/ngin3d/Image;
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxActor:Lcom/mediatek/ngin3d/Image;
    new-instance v1, Lcom/mediatek/ngin3d/Point;
    invoke-direct {v1}, Lcom/mediatek/ngin3d/Point;-><init>()V
    const/4 v2, 0x0
    int-to-float v2, v2                 # x = 0.0f (Bildschirmmitte auf Kamera-Achse)
    const/high16 v3, 0x41780000         # y = 15.5f
    int-to-float v4, v5                 # z = 0.0f (v5 == 0 aus Prolog)
    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/Point;->set(FFF)V
    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Image;->setPosition(Lcom/mediatek/ngin3d/Point;)V
    # setScale(s,s,1), s = mTouchArea*12
    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const/high16 v3, 0x41400000         # 12.0f
    mul-float/2addr v2, v3
    const/high16 v4, 0x3f800000                # 1.0f
    new-instance v3, Lcom/mediatek/ngin3d/Scale;
    invoke-direct {v3, v2, v2, v4}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V
    invoke-virtual {v0, v3}, Lcom/mediatek/ngin3d/Image;->setScale(Lcom/mediatek/ngin3d/Scale;)V
    # Layer.add(mBoxActor)
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;
    const/4 v4, 0x1
    new-array v4, v4, [Lcom/mediatek/ngin3d/Actor;
    const/4 v5, 0x0
    aput-object v0, v4, v5
    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V
:box1_skip_create
    # Box-Groesse (hit-test + Skalierung) aus mTouchArea + Sichtbarkeit (jeder onResume)
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScreenW:I
    int-to-float v3, v3
    const/high16 v4, 0x3f000000          # 0.5f
    mul-float/2addr v3, v4
    iput v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxCx:F
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScreenH:I
    int-to-float v3, v3
    mul-float/2addr v3, v4
    iput v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxCy:F
    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    mul-float/2addr v2, v4        # area*0.5
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScreenW:I
    int-to-float v3, v3
    mul-float/2addr v2, v3
    iput v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxHalfW:F
    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    mul-float/2addr v2, v4        # area * 0.5 (v4 = 0.5f)
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mScreenH:I
    int-to-float v3, v3
    mul-float/2addr v2, v3
    iput v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxHalfH:F
    # setScale(s,s,1), s = mTouchArea*12
    iget v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const/high16 v3, 0x41400000   # 12.0f
    mul-float/2addr v2, v3
    const/high16 v4, 0x3f800000          # 1.0f
    new-instance v3, Lcom/mediatek/ngin3d/Scale;
    invoke-direct {v3, v2, v2, v4}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxActor:Lcom/mediatek/ngin3d/Image;
    if-eqz v0, :box1_skip_vis
    invoke-virtual {v0, v3}, Lcom/mediatek/ngin3d/Image;->setScale(Lcom/mediatek/ngin3d/Scale;)V
    # setVisible(showTouchArea && mTouchGate && isPreview())
    iget-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mShowTouchArea:Z
    if-eqz v1, :box1_hide
    iget-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchGate:Z
    if-eqz v1, :box1_hide
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->isPreview()Z
    move-result v1
    if-eqz v1, :box1_hide
    const/4 v1, 0x1
    goto :box1_setvis
:box1_hide
    const/4 v1, 0x0
:box1_setvis
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxActor:Lcom/mediatek/ngin3d/Image;
    if-eqz v0, :box1_skip_vis
    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Image;->setVisible(Z)V
    # Log: box: showTouchArea=.. gate=.. preview=.. area=..
    sget-object v1, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "box: showTouchArea="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mShowTouchArea:Z
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " gate="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchGate:Z
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " preview="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " area="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
:box1_skip_vis
    .line 794
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;

    const-string v2, "bgColor"

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDefaultColor:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefBgColor:Ljava/lang/String;

    .line 796
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Audio permission: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioPermission:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 797
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Enable light: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEnableLight:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Charging animation: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mIsChargingAnim:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Microphone detection: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicroDetection:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Touch gate: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchGate:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Touch area: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Motion sensitivity: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMotionSensitivity:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Background color: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefBgColor:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 803
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_0

    .line 804
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAccelerometer:Landroid/hardware/Sensor;

    const/4 v3, 0x2

    invoke-virtual {v1, p0, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 808
    :cond_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mUpdateTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 809
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mElapsedLast:J

    .line 811
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mAudioPermission:Z

    if-eqz v1, :cond_1

    .line 813
    :try_start_0
    new-instance v1, Landroid/media/MediaRecorder;

    invoke-direct {v1}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    .line 814
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 815
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 816
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 817
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    const-string v2, "/dev/null"

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 818
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->prepare()V

    .line 819
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone prepare successfully"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 834
    :goto_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    if-eqz v1, :cond_1

    .line 836
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->start()V

    .line 837
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicUnsupported:Z

    .line 838
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone start successfully"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    .line 852
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_2

    .line 853
    iget-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicUnsupported:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMicroDetection:Z

    if-eqz v1, :cond_2

    .line 854
    const-string v1, "My3dPlant-WService"

    const-string v2, "MicroDetection - dance animation on"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-lt v1, v2, :cond_4

    .line 856
    const-string v1, "My3dPlant-WService"

    const-string v2, "Dance animation resume api is only available after android-4.4"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->resume()V

    .line 869
    :cond_2
    :goto_2
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefBgColor:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 870
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefBgColor:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    .line 871
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlant:Lcom/mediatek/ngin3d/Glo3D;

    const-string v2, "Plane001"

    const-string v3, "M_DIFFUSE_TEXTURE"

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCurrBgColor:Ljava/lang/String;

    .line 872
    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantUtil;->getAssetImageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 871
    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    :cond_3
    return-void

    .line 820
    :catch_0
    move-exception v0

    .line 821
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone prepare error: IllegalStateException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto :goto_0

    .line 823
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v0

    .line 824
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone prepare error: IOException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 825
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto :goto_0

    .line 826
    .end local v0    # "e":Ljava/io/IOException;
    :catch_2
    move-exception v0

    .line 827
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone prepare error: RuntimeException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto :goto_0

    .line 829
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_3
    move-exception v0

    .line 830
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone prepare error: Exception"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 831
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto/16 :goto_0

    .line 839
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_4
    move-exception v0

    .line 840
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone start error: IllegalStateException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto/16 :goto_1

    .line 842
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_5
    move-exception v0

    .line 843
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone start error: RuntimeException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto/16 :goto_1

    .line 845
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :catch_6
    move-exception v0

    .line 846
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "My3dPlant-WService"

    const-string v2, "onResume: microphone start error: Exception"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 847
    invoke-direct {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->setMicUnsupported()V

    goto/16 :goto_1

    .line 860
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_4
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-nez v1, :cond_2

    .line 861
    const-string v1, "My3dPlant-WService"

    const-string v2, "Dance animation resume api is not available before android-4.4, so use start api instead"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDanceAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    goto/16 :goto_2
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 8
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .prologue
    iget-boolean v7, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLockRotation:Z
    if-eqz v7, :cond_sensor_lock_skip
    return-void
    :cond_sensor_lock_skip
    const v7, 0x3951b717    # 2.0E-4f

    .line 552
    const/4 v1, 0x0

    .line 554
    .local v1, "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDisplay:Landroid/view/Display;

    if-eqz v5, :cond_0

    .line 555
    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mDisplay:Landroid/view/Display;

    invoke-virtual {v5}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 557
    .local v0, "rot":I
    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    mul-float v2, v5, v7

    .line 558
    .local v2, "x":F
    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v6, 0x1

    aget v5, v5, v6

    mul-float v3, v5, v7

    .line 559
    .local v3, "y":F
    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v6, 0x2

    aget v5, v5, v6

    mul-float v4, v5, v7

    .line 565
    .local v4, "z":F
    packed-switch v0, :pswitch_data_0

    .line 580
    :goto_0
    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v5, v1}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v5

    iput-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mSceneGravity:Lcom/mediatek/ngin3d/Vec3;

    .line 584
    .end local v0    # "rot":I
    .end local v2    # "x":F
    .end local v3    # "y":F
    .end local v4    # "z":F
    :goto_1
    return-void

    .line 567
    .restart local v0    # "rot":I
    .restart local v2    # "x":F
    .restart local v3    # "y":F
    .restart local v4    # "z":F
    :pswitch_0
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    .end local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    invoke-direct {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 568
    .restart local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    goto :goto_0

    .line 570
    :pswitch_1
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    .end local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    neg-float v5, v3

    invoke-direct {v1, v5, v2, v4}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 571
    .restart local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    goto :goto_0

    .line 573
    :pswitch_2
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    .end local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    neg-float v5, v2

    neg-float v6, v3

    invoke-direct {v1, v5, v6, v4}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 574
    .restart local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    goto :goto_0

    .line 576
    :pswitch_3
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    .end local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    neg-float v5, v2

    invoke-direct {v1, v3, v5, v4}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .restart local v1    # "screenGrav":Lcom/mediatek/ngin3d/Vec3;
    goto :goto_0

    .line 582
    .end local v0    # "rot":I
    .end local v2    # "x":F
    .end local v3    # "y":F
    .end local v4    # "z":F
    :cond_0
    const-string v5, "My3dPlant-WService"

    const-string v6, "onSensorChanged: mDisplay is null"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 565
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 4
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 397
    const-string v1, "My3dPlant-WService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSurfaceChanged: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onSurfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 400
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v1, p3, p4}, Lcom/mediatek/ngin3d/Layer;->setViewportSize(II)V

    .line 401
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v1, p3, p4}, Lcom/mediatek/ngin3d/Layer;->setViewportSize(II)V

    .line 403
    if-le p3, p4, :cond_0

    const/high16 v0, 0x42000000    # 32.0f

    .line 405
    .local v0, "fov":F
    :goto_0
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPlantLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v1, v0}, Lcom/mediatek/ngin3d/Layer;->setCameraFov(F)V

    .line 406
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mFireflyLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v1, v0}, Lcom/mediatek/ngin3d/Layer;->setCameraFov(F)V

    .line 407
    return-void

    .line 403
    .end local v0    # "fov":F
    :cond_0
    const v0, 0x41bf3333    # 23.9f

    goto :goto_0
.end method

.method public onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 411
    const-string v0, "My3dPlant-WService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSurfaceDestroyed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mEngine:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 413
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 14
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    const v5, 0x36a7c5ac    # 5.0E-6f

    const/4 v6, 0x0

    # === BOX1: Ecke gezogen in Vorschau -> touchArea neu berechnen ===
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I
    move-result v9
    const/4 v10, 0x2            # ACTION_MOVE
    if-ne v9, v10, :box1_skip_move
    iget-boolean v10, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mResizeCorner:Z
    if-eqz v10, :box1_skip_move
    # x, y
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v12
    # w (v10) und h (v10 nachher), cx=v13, cy=v10
    iget-object v10, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v10}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v10
    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v10
    iget v10, v10, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v10, v10               # v10 = w
    move v8, v10                        # v8 = w (spaeter fuer Teilung)
    const/high16 v9, 0x3f000000         # 0.5f
    move v13, v10
    mul-float/2addr v13, v9             # v13 = cx = w/2
    iget-object v10, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v10}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v10
    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v10
    iget v10, v10, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v10, v10               # v10 = h
    mul-float/2addr v10, v9             # v10 = cy = h/2
    # dx = |x - cx|  (v11 = x)
    sub-float v11, v11, v13
    int-to-float v6, v6                 # v6 = 0.0f (v6 war int 0 aus Prolog)
    cmpg-float v6, v11, v6
    if-gez v6, :box1_mdx_pos
    neg-float v11, v11
:box1_mdx_pos
    # dy = |y - cy|  (v12 = y, v10 = cy)
    const/4 v7, 0x0
    int-to-float v7, v7               # v7 = 0.0f
    sub-float v12, v12, v10
    cmpg-float v6, v12, v7
    if-gez v6, :box1_mdy_pos
    neg-float v12, v12
:box1_mdy_pos
    # half = max(|dx|, |dy|) -> v12
    cmpg-float v13, v11, v12
    if-lez v13, :box1_half_dy
    move v12, v11
    goto :box1_have_half
:box1_half_dy
:box1_have_half
    # areaPct = round(half * 200 / w), clamp 20..100  (v12 = half float, v8 = w float)
    const/high16 v13, 0x43480000        # 200.0f
    mul-float/2addr v12, v13
    div-float/2addr v12, v8             # v12 = areaPct float, v8 = w
    move v5, v8                         # v5 = w sichern (v5 auf diesem Pfad nicht mehr gebraucht)
    const/high16 v13, 0x3f000000        # 0.5f
    add-float/2addr v12, v13
    float-to-int v12, v12               # v12 = areaPct int
    const v6, 0x14                      # 20 (v6 ist hier bereits Integer vom cmpg-float oben)
    if-lt v12, v6, :box1_clamp_min
    const v6, 0x64                      # 100
    if-gt v12, v6, :box1_clamp_max
    goto :box1_clamp_done
:box1_clamp_min
    move v12, v6
    goto :box1_clamp_done
:box1_clamp_max
    move v12, v6
:box1_clamp_done
    # mTouchArea = area / 100
    int-to-float v12, v12
    const/high16 v6, 0x42c80000         # 100.0f
    div-float/2addr v12, v6
    iput v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    # Pref touchArea speichern (v5 = w bleibt als Float erhalten)
    iget-object v13, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mPrefs:Landroid/content/SharedPreferences;
    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v8
    const-string v9, "touchArea"
    invoke-interface {v8, v9, v12}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    move-result-object v8
    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V
    # mBoxHalfW = mTouchArea*0.5*w (v5 = w)
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const/high16 v13, 0x3f000000        # 0.5f
    mul-float/2addr v12, v13
    mul-float/2addr v12, v5             # v5 = w
    iput v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxHalfW:F
    # mBoxHalfH = mTouchArea*0.5*h (h neu laden, v8 ist nach Pref-Block frei)
    iget-object v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v8}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v8
    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v8
    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v8, v8                 # v8 = h
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const/high16 v13, 0x3f000000        # 0.5f
    mul-float/2addr v12, v13
    mul-float/2addr v12, v8             # v12 = area*0.5*h
    iput v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxHalfH:F
    # Box neu skalieren: s = mTouchArea*12
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const/high16 v13, 0x41400000        # 12.0f
    mul-float/2addr v12, v13
    const/high16 v11, 0x3f800000        # 1.0f
    new-instance v13, Lcom/mediatek/ngin3d/Scale;
    invoke-direct {v13, v12, v12, v11}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V
    iget-object v11, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxActor:Lcom/mediatek/ngin3d/Image;
    if-eqz v11, :box1_skip_setscale
    invoke-virtual {v11, v13}, Lcom/mediatek/ngin3d/Image;->setScale(Lcom/mediatek/ngin3d/Scale;)V
:box1_skip_setscale
    # Log: boxResize: area=..
    sget-object v11, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "boxResize: area="
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    iget v9, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    sget-object v13, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    invoke-static {v13, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
:box1_skip_move
    # === G1 Touch-Gate per UI: touchGate ein/aus + touchArea-Regler ===
    .line 940
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I
    move-result v8

    if-nez v8, :gate_g1_check

    :gate_g1_down
    iget-object v9, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v9}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v9
    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v11

    # === BOX1: Box-Ecke getroffen? (nur Vorschau + Schalter an) ===
    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z
    move-result v9
    if-eqz v9, :box1_skip_corner_reload
    iget-boolean v9, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mShowTouchArea:Z
    if-eqz v9, :box1_skip_corner_reload
    # cx, cy, hw, hh (alle Float)
    iget v9, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxCx:F
    iget v13, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxCy:F
    # dx = |x - cx|  (v10 = x)
    sub-float v12, v10, v9
    const/4 v6, 0x0
    int-to-float v6, v6               # v6 = 0.0f
    cmpg-float v6, v12, v6
    if-gez v6, :box1_dx_pos
    neg-float v12, v12
:box1_dx_pos
    # hw - 60 <= dx <= hw + 60 ?
    iget v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxHalfW:F
    const/high16 v8, 0x42700000              # 60.0f
    add-float/2addr v6, v8            # v6 = hw + 60
    cmpg-float v9, v12, v6
    if-gtz v9, :box1_skip_corner_reload
    sub-float/2addr v6, v8            # v6 = hw
    sub-float/2addr v6, v8            # v6 = hw - 60
    cmpg-float v9, v6, v12
    if-gtz v9, :box1_skip_corner_reload
    # dy = |y - cy|  (v11 = y, v13 = cy)
    sub-float v12, v11, v13
    const/4 v7, 0x0
    int-to-float v7, v7               # v7 = 0.0f
    cmpg-float v9, v12, v7
    if-gez v9, :box1_dy_pos
    neg-float v12, v12
:box1_dy_pos
    # hh - 60 <= dy <= hh + 60 ?
    iget v6, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mBoxHalfH:F
    add-float/2addr v6, v8            # v6 = hh + 60  (v8 == 60.0f)
    cmpg-float v9, v12, v6
    if-gtz v9, :box1_skip_corner_reload
    sub-float/2addr v6, v8            # v6 = hh
    sub-float/2addr v6, v8            # v6 = hh - 60
    cmpg-float v9, v6, v12
    if-gtz v9, :box1_skip_corner_reload
    # TREFFER -> Ecke ziehen beginnen
    const/4 v8, 0x1
    iput-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mResizeCorner:Z
    iput-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchOk:Z
    return-void
:box1_skip_corner_reload
    # DisplayMetrics-Objekt wiederherstellen (v9 wurde uebergeben)
    iget-object v9, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v9}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v9
    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v9
:box1_skip_corner
    # Check mTouchGate
    iget-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchGate:Z
    if-nez v8, :gate_g1_rect

    # === Gate OFF: accept everything ===
    const/4 v8, 0x1
    iput-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchOk:Z

    # Log: accepted x=.. y=.. gate=false area=..
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const-string v9, "onTouchEvent: DOWN accepted x="
    goto :gate_g1_log

    :gate_g1_rect

    # Get width as float
    iget v9, v9, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v9, v9              # v9 = w (float)

    # halfW = mTouchArea * 0.5f * w
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F  # v12 = touchArea
    const/high16 v13, 0x3f000000     # v13 = 0.5f
    mul-float/2addr v12, v13         # v12 = touchArea * 0.5f
    mul-float/2addr v12, v9          # v12 = halfW

    # centerX = w * 0.5f (v9 = w)
    const v13, 0x3f000000            # v13 = 0.5f
    mul-float/2addr v9, v13          # v9 = centerX

    # |x - centerX| <= halfW
    sub-float v13, v10, v9           # v13 = x - centerX
    const v9, 0x00000000             # v9 = 0.0f
    cmpg-float v9, v13, v9           # compare v13 with 0
    if-gez v9, :gate_g1_x_pos
    neg-float v13, v13               # v13 = -(x - centerX)
    :gate_g1_x_pos
    # v13 = |x - centerX|, v12 = halfW
    cmpg-float v9, v13, v12          # compare |x-centerX| with halfW
    if-gtz v9, :gate_g1_bad          # |x-centerX| > halfW → bad

    # Get height
    iget-object v9, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v9}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->getResources()Landroid/content/res/Resources;
    move-result-object v9
    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v9
    iget v9, v9, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v9, v9              # v9 = h (float)

    # halfH = mTouchArea * 0.5f * h
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F  # v12 = touchArea
    const/high16 v13, 0x3f000000     # v13 = 0.5f
    mul-float/2addr v12, v13         # v12 = touchArea * 0.5f
    mul-float/2addr v12, v9          # v12 = halfH

    # centerY = h * 0.5f (v9 = h)
    const v13, 0x3f000000            # v13 = 0.5f
    mul-float/2addr v9, v13          # v9 = centerY

    # |y - centerY| <= halfH
    sub-float v13, v11, v9           # v13 = y - centerY
    const v9, 0x00000000             # v9 = 0.0f
    cmpg-float v9, v13, v9
    if-gez v9, :gate_g1_y_pos
    neg-float v13, v13
    :gate_g1_y_pos
    # v13 = |y - centerY|, v12 = halfH
    cmpg-float v9, v13, v12
    if-gtz v9, :gate_g1_bad

    # Both checks passed → accept
    const/4 v8, 0x1
    iput-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchOk:Z

    # Log: accepted x=.. y=.. gate=true area=..
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const-string v9, "onTouchEvent: DOWN accepted x="
    goto :gate_g1_log

    :gate_g1_bad

    const/4 v8, 0x0
    iput-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchOk:Z

    # Log: ignored x=.. y=.. gate=true area=..
    iget v12, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchArea:F
    const-string v9, "onTouchEvent: DOWN ignored x="

    :gate_g1_log
    # v9 = log prefix ("accepted"/"ignored")
    # v10 = x, v11 = y
    # v12 = area (float)
    iget-boolean v13, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchGate:Z  # v13 = gate boolean

    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, " y="
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, " gate="
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, " area="
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    sget-object v9, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->TAG:Ljava/lang/String;
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :gate_g1_check
    iget-boolean v8, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchOk:Z
    if-eqz v8, :gate_g1_return
    goto :gate_g1_cont

    :gate_g1_return
    return-void

    :gate_g1_cont
    .line 941
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v3, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 971
    :goto_0
    return-void

    .line 945
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_2

    .line 946
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v3, v4, v5}, Lcom/mediatek/ngin3d/Point;->set(FF)V

    .line 947
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mLastTouch:Lcom/mediatek/ngin3d/Point;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Point;->set(Lcom/mediatek/ngin3d/Point;)V

    .line 948
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    long-to-float v3, v4

    iput v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeDown:F

    .line 970
    :cond_1
    :goto_1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->onTouchEvent(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 949
    :cond_2
    # BOX1: Ziehen beendet -> Flag zuruecksetzen (Pflanze nicht bewegen)
    iget-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mResizeCorner:Z
    if-eqz v3, :box1_skip_up_reset
    const/4 v3, 0x0
    iput-boolean v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mResizeCorner:Z
    return-void
:box1_skip_up_reset
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4

    .line 951
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    long-to-float v3, v4

    iget v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTimeDown:F

    sub-float/2addr v3, v4

    const/high16 v4, 0x43fa0000    # 500.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_3

    .line 953
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mCameraRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v4, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 954
    .local v0, "impulse":Lcom/mediatek/ngin3d/Vec3;
    invoke-direct {p0, v0, v7}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->addImpulse(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 957
    .end local v0    # "impulse":Lcom/mediatek/ngin3d/Vec3;
    :cond_3
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGravityOffset:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v3, v6, v6, v6}, Lcom/mediatek/ngin3d/Vec3;->set(FFF)V

    .line 958
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    iput v7, v3, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mExtraDamping:F

    goto :goto_1

    .line 959
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    .line 960
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchPoint:Lcom/mediatek/ngin3d/Point;

    iget v4, v4, Lcom/mediatek/ngin3d/Point;->x:F

    sub-float/2addr v3, v4

    mul-float v1, v3, v5

    .line 961
    .local v1, "xChange":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mTouchPoint:Lcom/mediatek/ngin3d/Point;

    iget v4, v4, Lcom/mediatek/ngin3d/Point;->y:F

    sub-float/2addr v3, v4

    mul-float v2, v3, v5

    .line 962
    .local v2, "yChange":F
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMotionSensitivity:F

    mul-float/2addr v1, v3

    .line 963
    iget v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mMotionSensitivity:F

    mul-float/2addr v2, v3

    .line 965
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGravityOffset:Lcom/mediatek/ngin3d/Vec3;

    neg-float v4, v1

    const/high16 v5, 0x40200000    # 2.5f

    mul-float v6, v1, v1

    mul-float v7, v2, v2

    add-float/2addr v6, v7

    float-to-double v6, v6

    .line 966
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    neg-float v6, v2

    .line 965
    invoke-virtual {v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Vec3;->set(FFF)V

    .line 967
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    const v4, 0x3f7eb852    # 0.995f

    iput v4, v3, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mExtraDamping:F

    goto :goto_1
.end method
